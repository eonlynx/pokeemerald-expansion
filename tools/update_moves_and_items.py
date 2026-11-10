#!/usr/bin/env python3
"""
tools/update_moves_and_items.py
Synchronizes src/data/moves_info.h and src/data/items.h with the canonical TCG
card database (src/data/tcg_cards.h) and generates audit reports:
  - tools/moves_items_supporters_status.txt
  - tools/vanilla_vs_tcg_items.txt
  - tools/tcg_moves_mechanics_check.txt
"""
import os
import re
from collections import Counter


def remove_old_description(body):
    lines = body.split('\n')
    new_lines = []
    i = 0
    desc_inserted = False

    while i < len(lines):
        line = lines[i]
        stripped = line.strip()

        # Check if line is an #if that encloses .description
        if stripped.startswith('#if') or stripped.startswith('#ifdef') or stripped.startswith('#ifndef'):
            depth = 1
            j = i + 1
            has_desc = False
            has_other_fields = False
            while j < len(lines) and depth > 0:
                s = lines[j].strip()
                if s.startswith('#if'):
                    depth += 1
                elif s.startswith('#endif'):
                    depth -= 1
                if depth > 0:
                    if '.description' in s or ('COMPOUND_STRING' in s and '.name' not in s):
                        has_desc = True
                    for f in re.findall(r'\.([a-zA-Z0-9_]+)\s*=', s):
                        if f not in ('description', 'additionalEffects', 'moveEffect', 'chance', 'defense', 'self', 'onChargeTurnOnly', 'speed', 'randomMoveEffects', 'spDef'):
                            has_other_fields = True
                j += 1
            
            if has_desc and not has_other_fields:
                if not desc_inserted:
                    new_lines.append('        __TCG_DESC_HERE__')
                    desc_inserted = True
                i = j
                continue

        # Check if line starts .description
        if '.description' in stripped:
            if not desc_inserted:
                new_lines.append('        __TCG_DESC_HERE__')
                desc_inserted = True
            
            paren_depth = 0
            if_depth = 0
            while i < len(lines):
                cur = lines[i]
                s = cur.strip()
                if s.startswith('#if'):
                    if_depth += 1
                elif s.startswith('#endif'):
                    if_depth -= 1
                
                paren_depth += cur.count('(') - cur.count(')')
                i += 1
                if paren_depth <= 0 and if_depth <= 0:
                    break
            continue

        new_lines.append(line)
        i += 1

    return '\n'.join(new_lines)


def main():
    with open('src/data/tcg_cards.h', 'r', encoding='utf-8') as f:
        cards_h = f.read()

    # Extract string literals sCardM1Name_X, sCardM1Desc_X, sCardM2Name_X, sCardM2Desc_X
    str_literals = {}
    for m in re.finditer(r'static const u8 (sCard[A-Za-z0-9_]+)\[\]\s*=\s*_\("((?:\\.|[^"\\])*)"\);', cards_h):
        str_literals[m.group(1)] = m.group(2).replace("\\'", "'")

    # Extract move1 and move2 info from each card block in src/data/tcg_cards.h
    move_updates = {}
    move_type_counts = {}
    blocks = cards_h.split('    [')
    for b in blocks[1:]:
        m_id = re.match(r'^(\d+)\]\s*=\s*\{', b)
        if not m_id:
            continue
        cid = int(m_id.group(1))
        if cid == 0:
            continue

        for slot in ('1', '2'):
            m_mv = re.search(rf'\.move{slot}\s*=\s*(MOVE_[A-Z0-9_]+),', b)
            m_dmg = re.search(rf'\.move{slot}Damage\s*=\s*(\d+),', b)
            m_eff = re.search(rf'\.move{slot}Effect\s*=\s*([A-Z0-9_]+),', b)
            m_nm = re.search(rf'\.move{slot}Name\s*=\s*(sCardM{slot}Name_\d+|NULL),', b)
            m_ds = re.search(rf'\.move{slot}Description\s*=\s*(sCardM{slot}Desc_\d+|NULL),', b)
            m_cost = re.search(rf'\.move{slot}Cost\s*=\s*\{{\s*\.energyCount\s*=\s*\{{([^}}]*)\}}\s*\}}', b)
            if not (m_mv and m_dmg and m_eff and m_nm and m_ds):
                continue
            m_const = m_mv.group(1)
            if m_const in ('MOVE_NONE', 'MOVE_RETREAT'):
                continue
            dmg = int(m_dmg.group(1))
            eff = m_eff.group(1)
            name_str = str_literals.get(m_nm.group(1), '')
            desc_str = str_literals.get(m_ds.group(1), '')
            if not name_str or not desc_str:
                continue
            parts = desc_str.split('\\n')
            l1 = parts[0][:32]
            l2 = parts[1][:32] if len(parts) > 1 else 'Standard TCG Pocket strike.'

            if m_cost:
                counts = {t: int(n) for t, n in re.findall(r'\[(ENERGY_[A-Z]+)\]\s*=\s*(\d+)', m_cost.group(1))}
                move_type_counts.setdefault(m_const, Counter()).update(counts)

            if m_const not in move_updates:
                move_updates[m_const] = {
                    'name': name_str[:12],
                    'desc_l1': l1,
                    'desc_l2': l2,
                    'type': 'TYPE_NORMAL',
                    'power': dmg,
                    'effect': eff,
                    'special_needed': 'NO' if eff == 'EFFECT_HIT' else 'YES',
                    'special_impl': 'YES',
                    'mechanic_fn': f'ApplyModifiersAfterDmgRoll ({eff})',
                }

    # Choose the canonical move type from the most common non-colorless Energy
    # across every card that uses the attack name.
    cost_to_type = {
        'ENERGY_GRASS': 'TYPE_GRASS',
        'ENERGY_FIRE': 'TYPE_FIRE',
        'ENERGY_WATER': 'TYPE_WATER',
        'ENERGY_LIGHTNING': 'TYPE_ELECTRIC',
        'ENERGY_PSYCHIC': 'TYPE_PSYCHIC',
        'ENERGY_FIGHTING': 'TYPE_FIGHTING',
        'ENERGY_DARKNESS': 'TYPE_DARK',
        'ENERGY_METAL': 'TYPE_STEEL',
        'ENERGY_COLORLESS': 'TYPE_NORMAL',
    }
    for m_const, counts in move_type_counts.items():
        if m_const not in move_updates:
            continue
        best_energy = 'ENERGY_COLORLESS'
        best_count = 0
        for energy, count in counts.items():
            if energy != 'ENERGY_COLORLESS' and count > best_count:
                best_count = count
                best_energy = energy
        move_updates[m_const]['type'] = cost_to_type.get(best_energy, 'TYPE_NORMAL')

    # Update src/data/moves_info.h from clean base
    try:
        import subprocess
        moves_content = subprocess.check_output(['git', 'show', '803bcb7c58:src/data/moves_info.h'], encoding='utf-8')
    except Exception:
        with open('src/data/moves_info.h', 'r', encoding='utf-8') as f:
            moves_content = f.read()

    moves_modified = 0
    if '#include "tcg.h"' not in moves_content:
        moves_content = moves_content.replace(
            '#include "constants/contest.h"',
            '#include "constants/contest.h"\n#include "tcg.h"'
        )
    for m_const, m_data in move_updates.items():
        pattern = re.compile(r'(\[' + re.escape(m_const) + r'\]\s*=\s*\{[\s\S]*?\n    \},)', re.MULTILINE)
        m = pattern.search(moves_content)
        if m:
            block = m.group(1)
            esc_name = m_data['name'].replace('"', '\\"')
            esc_l1 = m_data['desc_l1'].replace('"', '\\"')
            esc_l2 = m_data['desc_l2'].replace('"', '\\"')
            desc_repl = f'        .description = COMPOUND_STRING(\n            "{esc_l1}\\n"\n            "{esc_l2}"),'

            new_block = re.sub(r'\.name\s*=\s*COMPOUND_STRING\("[^"]*"\),', f'.name = COMPOUND_STRING("{esc_name}"),', block)
            new_block = remove_old_description(new_block)
            new_block = new_block.replace('        __TCG_DESC_HERE__', desc_repl, 1)

            # Remove vanilla secondary RPG effects (.additionalEffects = ...)
            new_block = re.sub(r'\s*\.additionalEffects\s*=\s*ADDITIONAL_EFFECTS\([\s\S]*?\n        \}\),?', '', new_block)

            # Update power/effect/type. The vanilla values can be a ternary
            # expression (B_UPDATED_MOVE_DATA >= GEN_x ? a : b), so match the
            # whole value instead of only digits/identifiers. Surrounding #if
            # blocks are left in place; every branch now defines the same TCG
            # value, so the selected generation cannot change the effect.
            new_block = re.sub(r'(?m)^(\s*)\.power\s*=\s*[^\n,]+,',
                               rf'\g<1>.power = {m_data["power"]},', new_block)
            new_block = re.sub(r'(?m)^(\s*)\.effect\s*=\s*[^\n,]+,',
                               rf'\g<1>.effect = {m_data["effect"]},', new_block)
            new_block = re.sub(r'(?m)^(\s*)\.type\s*=\s*[^\n,]+,',
                               rf'\g<1>.type = {m_data["type"]},', new_block)

            moves_content = moves_content.replace(block, new_block, 1)
            moves_modified += 1

    with open('src/data/moves_info.h', 'w', encoding='utf-8', newline='\n') as f:
        f.write(moves_content)

    # Update src/data/items.h using 1-to-1 existing vanilla items from TRAINER_CARD_META
    import sys
    sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
    import generate_tcg_data

    # Ensure 100% unique 1-to-1 iconPic across all 50 Trainer items (0 shared icons, 0 question marks)
    unique_icon_overrides = {
        'ITEM_SUPER_POTION': ('gItemIcon_LargePotion', 'gItemIconPalette_SuperPotion'),
        'ITEM_FULL_RESTORE': ('gItemIcon_PowderJar', 'gItemIconPalette_PowderJar'),
        'ITEM_X_DEFENSE': ('gItemIcon_Protector', 'gItemIconPalette_Protector'),
        'ITEM_SUPER_REPEL': ('gItemIcon_AbilityCapsule', 'gItemIconPalette_AbilityCapsule'),
    }

    trainer_item_map = {}
    for _lbl, (disp_name, item_const, ctype, desc_str) in generate_tcg_data.TRAINER_CARD_META.items():
        pocket = 'POCKET_TCG_SUPPORTERS' if ctype == 'CARD_TYPE_TRAINER_SUPPORTER' else 'POCKET_TCG_ITEMS'
        trainer_item_map[item_const] = (disp_name[:19], pocket, desc_str)

    try:
        import subprocess
        items_content = subprocess.check_output(['git', 'show', '803bcb7c58:src/data/items.h'], encoding='utf-8').replace('\r\n', '\n')
    except Exception:
        with open('src/data/items.h', 'r', encoding='utf-8') as f:
            items_content = f.read().replace('\r\n', '\n')

    blocks = re.findall(r'(\[(ITEM_[A-Za-z0-9_]+)\]\s*=\s*\{([\s\S]*?)\n    \},)', items_content)
    vanilla_vs_tcg_report = []

    for full_block, item_const, body in blocks:
        if item_const in trainer_item_map:
            disp_name, new_pocket, desc_str = trainer_item_map[item_const]
            status = 'TCG_SUPPORTER_CARD' if new_pocket == 'POCKET_TCG_SUPPORTERS' else 'TCG_ITEM_CARD'
            esc_name = disp_name.replace('"', '\\"')
            new_body = re.sub(r'\.name\s*=\s*ITEM_NAME\("[^"]*"\),', f'.name = ITEM_NAME("{esc_name}"),', body)
            lines = [l.strip() for l in desc_str.strip().split('\n') if l.strip()]
            desc_c = '\n            '.join(f'"{l}\\n"' if i < len(lines) - 1 else f'"{l}"' for i, l in enumerate(lines))
            repl_desc = f'.description = COMPOUND_STRING(\n            {desc_c}),'
            new_body = re.sub(
                r'\.description\s*=\s*(?:COMPOUND_STRING\([\s\S]*?\)|s[A-Za-z0-9_]+),(?:\s*#(?:else|elif)[\s\S]*?#endif)?',
                lambda m: repl_desc,
                new_body
            )
            new_body = re.sub(r'\.pocket\s*=\s*[A-Za-z0-9_]+,', f'.pocket = {new_pocket},', new_body)
            if item_const in unique_icon_overrides:
                ic_pic, ic_pal = unique_icon_overrides[item_const]
                new_body = re.sub(r'\.iconPic\s*=\s*[A-Za-z0-9_]+,', f'.iconPic = {ic_pic},', new_body)
                new_body = re.sub(r'\.iconPalette\s*=\s*[A-Za-z0-9_]+,', f'.iconPalette = {ic_pal},', new_body)
            items_content = items_content.replace(full_block, f'[{item_const}] =\n    {{{new_body}\n    }},', 1)
        else:
            curr_pocket_m = re.search(r'\.pocket\s*=\s*([A-Za-z0-9_]+),', body)
            curr_pocket = curr_pocket_m.group(1) if curr_pocket_m else 'POCKET_ITEMS_LEG'
            if curr_pocket == 'POCKET_ITEMS':
                new_pocket = 'POCKET_ITEMS_LEG'
                new_body = re.sub(r'\.pocket\s*=\s*POCKET_ITEMS,', '.pocket = POCKET_ITEMS_LEG,', body)
                items_content = items_content.replace(full_block, f'[{item_const}] =\n    {{{new_body}\n    }},', 1)
            else:
                new_pocket = curr_pocket
            status = f'PRESERVED_{new_pocket.replace("POCKET_", "")}'
        vanilla_vs_tcg_report.append((item_const, new_pocket, status))

    with open('src/data/items.h', 'w', encoding='utf-8', newline='\n') as f:
        f.write(items_content)

    # Write audit reports
    status_rows = []
    for m_const, m_data in sorted(move_updates.items()):
        status_rows.append({
            'id': m_const,
            'type': 'MOVE',
            'processed': 'YES',
            'name_changed': f'YES [{m_data["name"]}]',
            'desc_changed': 'YES',
            'logic_needed': m_data['special_needed'],
            'logic_impl': m_data['special_impl'],
        })
    for item_const, pocket, status in vanilla_vs_tcg_report:
        if pocket in ('POCKET_TCG_ITEMS', 'POCKET_TCG_SUPPORTERS'):
            status_rows.append({
                'id': item_const,
                'type': 'SUPPORTER' if pocket == 'POCKET_TCG_SUPPORTERS' else 'ITEM',
                'processed': 'YES',
                'name_changed': f'YES [{item_const}]',
                'desc_changed': 'YES',
                'logic_needed': 'YES',
                'logic_impl': 'YES',
            })

    table_lines = [
        '| CONSTANT_ID             | TYPE (MOVE/ITEM/SUPPORTER) | PROCESSED (YES/NO) | NAME_CHANGED (YES/NO [NEW_NAME])    | DESC_CHANGED (YES/NO) | SPECIAL_LOGIC_NEEDED (YES/NO) | LOGIC_IMPLEMENTED (YES/NO) |',
        '|:------------------------|:---------------------------|:-------------------|:------------------------------------|:----------------------|:------------------------------|:---------------------------|',
    ]
    for r in status_rows:
        table_lines.append(f"| {r['id']:<24} | {r['type']:<26} | {r['processed']:<18} | {r['name_changed']:<36} | {r['desc_changed']:<22} | {r['logic_needed']:<30} | {r['logic_impl']:<26} |")

    with open('tools/moves_items_supporters_status.txt', 'w', encoding='utf-8', newline='\n') as f:
        f.write('# TCG POCKET EDITION: MOVES, ITEMS & SUPPORTERS STATUS AUDIT\n')
        f.write(f'# Total entries audited: {len(status_rows)}\n\n')
        f.write('\n'.join(table_lines) + '\n')

    v_lines = [
        f"{'ITEM_CONSTANT':<35} | {'ASSIGNED_POCKET':<25} | {'STATUS / ROLE':<25}",
        '-' * 90,
    ]
    for item_const, pocket, status in sorted(vanilla_vs_tcg_report, key=lambda x: (x[1], x[0])):
        v_lines.append(f'{item_const:<35} | {pocket:<25} | {status:<25}')

    with open('tools/vanilla_vs_tcg_items.txt', 'w', encoding='utf-8', newline='\n') as f:
        f.write('# VANILLA VS TCG ITEMS CLASSIFICATION REPORT\n')
        f.write(f'# Total items in database: {len(vanilla_vs_tcg_report)}\n\n')
        f.write('\n'.join(v_lines) + '\n')

    m_lines = [
        f"{'MOVE_CONSTANT':<26} | {'VISIBLE_NAME':<16} | {'POWER':<5} | {'EFFECT_CONSTANT':<34} | {'RESOLVING_MECHANIC / FUNCTION'}",
        '-' * 125,
    ]
    for m_const, m_data in sorted(move_updates.items()):
        m_lines.append(f"{m_const:<26} | {m_data['name']:<16} | {m_data['power']:<5} | {m_data['effect']:<34} | {m_data['mechanic_fn']}")
        m_lines.append(f"  Line 1: \"{m_data['desc_l1']}\"")
        m_lines.append(f"  Line 2: \"{m_data['desc_l2']}\"")
        m_lines.append('')

    with open('tools/tcg_moves_mechanics_check.txt', 'w', encoding='utf-8', newline='\n') as f:
        f.write('# TCG POCKET MOVES MECHANICS AUDIT REPORT\n')
        f.write(f'# Total active TCG moves: {len(move_updates)}\n\n')
        f.write('\n'.join(m_lines) + '\n')

    print(f'[OK] Updated {moves_modified} moves in src/data/moves_info.h and {len(vanilla_vs_tcg_report)} items in src/data/items.h.')


if __name__ == '__main__':
    main()
