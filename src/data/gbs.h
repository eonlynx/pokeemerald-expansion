static const s16 sFrequencyTable[] =
{
    0x0000, // rest
    0xF82C, // C
    0xF89D, // C#
    0xF907, // D
    0xF96B, // D#
    0xF9CA, // E
    0xFA23, // F
    0xFA77, // F#
    0xFAC7, // G
    0xFB12, // G#
    0xFB58, // A
    0xFB9B, // A#
    0xFBDA, // B
    0xFC16, // C
    0xFC4E, // C#
    0xFC83, // D
    0xFCB5, // D#
    0xFCE5, // E
    0xFD11, // F
    0xFD3B, // F#
    0xFD63, // G
    0xFD89, // G#
    0xFDAC, // A
    0xFDCD, // A#
    0xFDED  // B
};

// Wave instruments transcribed from the Pokemon TCG (GBC) wave_instruments table.
// Each nybble in the table corresponds to an individual sample in a pattern.
static const u8 sWaveTrackPatterns[][16] = {
    { 0x79, 0xBD, 0xFF, 0xFF, 0xFF, 0xFF, 0xFD, 0xB9, 0x75, 0x31, 0x00, 0x00, 0x00, 0x00, 0x01, 0x35 }, // wave 0
    { 0x01, 0x12, 0x23, 0x34, 0x45, 0x56, 0x67, 0x77, 0x88, 0x99, 0xAA, 0xBB, 0xCC, 0xDD, 0xEE, 0xFF }, // wave 1
    { 0x46, 0x8A, 0xCC, 0xCC, 0xCC, 0xCC, 0xCA, 0x86, 0x42, 0x11, 0x00, 0x00, 0x00, 0x00, 0x01, 0x12 }, // wave 2
    { 0x7A, 0xDF, 0xFF, 0xDA, 0x74, 0x10, 0x00, 0x14, 0x7A, 0xDF, 0xFF, 0xDA, 0x74, 0x10, 0x00, 0x14 }, // wave 3
    { 0xEE, 0xEE, 0xEE, 0xEE, 0xEE, 0xEE, 0xEE, 0xEE, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00 }, // wave 4
    { 0xEE, 0xEE, 0xEE, 0xEE, 0xEE, 0xEE, 0xED, 0xCB, 0x21, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00 }, // wave 5
    { 0xCC, 0xCC, 0xCC, 0xCC, 0xBC, 0xCC, 0xBC, 0xCC, 0xC0, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x0B }  // wave 6
};

#define NOISE_DATA_END 0xFF

// Individual noise samples, arranged into groups of 3 bytes, with NOISE_DATA_END
// terminating the array when in the first slot.
static const u8 sNoiseData00[] =
{
    0x20, 0x11, 0x00,
    NOISE_DATA_END
};

static const u8 sNoiseData01[] =
{
    0x20, 0xC1, 0x33,
    NOISE_DATA_END
};

static const u8 sNoiseData02[] =
{
    0x20, 0xB1, 0x33,
    NOISE_DATA_END
};

static const u8 sNoiseData03[] =
{
    0x20, 0xA1, 0x33,
    NOISE_DATA_END
};

static const u8 sNoiseData04[] =
{
    0x20, 0x81, 0x33,
    NOISE_DATA_END
};

static const u8 sNoiseData05[] =
{
    0x27, 0x84, 0x37, 
    0x26, 0x84, 0x36, 
    0x25, 0x83, 0x35, 
    0x24, 0x83, 0x34, 
    0x23, 0x82, 0x33, 
    0x22, 0x81, 0x32,
    NOISE_DATA_END
};

static const u8 sNoiseData06[] =
{
    0x20, 0x51, 0x2A,
    NOISE_DATA_END
};

static const u8 sNoiseData07[] =
{
    0x21, 0x41, 0x2B, 
    0x20, 0x61, 0x2A,
    NOISE_DATA_END
};

static const u8 sNoiseData08[] =
{
    0x20, 0x81, 0x10,
    NOISE_DATA_END
};

static const u8 sNoiseData09[] =
{
    0x20, 0x82, 0x23,
    NOISE_DATA_END
};

static const u8 sNoiseData010[] =
{
    0x20, 0x82, 0x25,
    NOISE_DATA_END
};

static const u8 sNoiseData011[] =
{
    0x20, 0x82, 0x26,
    NOISE_DATA_END
};

static const u8 sNoiseData012[] =
{
    0x20, 0xA1, 0x10,
    NOISE_DATA_END
};

static const u8 sNoiseData16[] =
{
    0x20, 0xA2, 0x11,
    NOISE_DATA_END
};

static const u8 sNoiseData17[] =
{
    0x20, 0xA2, 0x50,
    NOISE_DATA_END
};

static const u8 sNoiseData18[] =
{
    0x20, 0xA1, 0x18, 
    0x20, 0x31, 0x33,
    NOISE_DATA_END
};

static const u8 sNoiseData19[] =
{
    0x22, 0x91, 0x28, 
    0x20, 0x71, 0x18,
    NOISE_DATA_END
};

static const u8 sNoiseData110[] =
{
    0x20, 0x91, 0x22,
    NOISE_DATA_END
};

static const u8 sNoiseData111[] =
{
    0x20, 0x71, 0x22,
    NOISE_DATA_END
};

static const u8 sNoiseData112[] =
{
    0x20, 0x61, 0x22,
    NOISE_DATA_END
};

static const u8 sNoiseData30[] =
{
    NOISE_DATA_END
};

static const u8 sNoiseData31[] =
{
    0x20, 0x91, 0x33,
    NOISE_DATA_END
};

static const u8 sNoiseData32[] =
{
    0x20, 0x51, 0x32,
    NOISE_DATA_END
};

static const u8 sNoiseData33[] =
{
    0x20, 0x81, 0x31,
    NOISE_DATA_END
};

static const u8 sNoiseData34[] =
{
    0x20, 0x88, 0x6B, 
    0x20, 0x71, 0x00,
    NOISE_DATA_END
};

static const u8 sNoiseData35[] =
{
    0x30, 0x91, 0x18,
    NOISE_DATA_END
};

static const u8 sNoiseData36[] =
{
    0x20, 0x11, 0x11,
    NOISE_DATA_END
};

static const u8 sNoiseData37[] =
{
    0x27, 0x92, 0x10,
    NOISE_DATA_END
};

static const u8 sNoiseData38[] =
{
    0x33, 0x91, 0x00, 
    0x33, 0x11, 0x00,
    NOISE_DATA_END
};

static const u8 sNoiseData39[] =
{
    0x33, 0x91, 0x11, 
    0x33, 0x11, 0x00,
    NOISE_DATA_END
};

static const u8 sNoiseData311[] =
{
    0x20, 0xA8, 0x6B, 
    0x20, 0x71, 0x00,
    NOISE_DATA_END
};

static const u8 sNoiseData312[] =
{
    0x20, 0x84, 0x12,
    NOISE_DATA_END
};

static const u8 sNoiseData45[] =
{
    0x20, 0xA1, 0x31,
    NOISE_DATA_END
};

static const u8 sNoiseData47[] =
{
    0x33, 0x81, 0x00, 
    0x33, 0x11, 0x00,
    NOISE_DATA_END
};

static const u8 sNoiseData48[] =
{
    0x33, 0x51, 0x21, 
    0x33, 0x11, 0x11,
    NOISE_DATA_END
};

static const u8 sNoiseData49[] =
{
    0x33, 0x51, 0x50, 
    0x33, 0x11, 0x11,
    NOISE_DATA_END
};

static const u8 sNoiseData410[] =
{
    0x33, 0x81, 0x21, 
    0x33, 0x11, 0x11,
    NOISE_DATA_END
};

static const u8 sNoiseData412[] =
{
    0x33, 0x88, 0x15, 
    0x20, 0x65, 0x12,
    NOISE_DATA_END
};

// Groups the separate samples into sample groups
static const u8 *const sNoiseDataGroup0[] =
{
    sNoiseData00,
    sNoiseData01,
    sNoiseData02,
    sNoiseData03,
    sNoiseData04,
    sNoiseData05,
    sNoiseData06,
    sNoiseData07,
    sNoiseData08,
    sNoiseData09,
    sNoiseData010,
    sNoiseData011,
    sNoiseData012
};

static const u8 *const sNoiseDataGroup1[] =
{
    sNoiseData00,
    sNoiseData08,
    sNoiseData09,
    sNoiseData010,
    sNoiseData011,
    sNoiseData012,
    sNoiseData16,
    sNoiseData17,
    sNoiseData18,
    sNoiseData19,
    sNoiseData110,
    sNoiseData111,
    sNoiseData112
};

static const u8 *const sNoiseDataGroup2[] =
{
    sNoiseData00,
    sNoiseData01,
    sNoiseData110,
    sNoiseData111,
    sNoiseData112,
    sNoiseData05,
    sNoiseData06,
    sNoiseData07,
    sNoiseData08,
    sNoiseData09,
    sNoiseData010,
    sNoiseData011,
    sNoiseData012
};

static const u8 *const sNoiseDataGroup3[] =
{
    sNoiseData30,
    sNoiseData31,
    sNoiseData32,
    sNoiseData33,
    sNoiseData34,
    sNoiseData35,
    sNoiseData36,
    sNoiseData37,
    sNoiseData38,
    sNoiseData39,
    sNoiseData30,
    sNoiseData311,
    sNoiseData312
};

static const u8 *const sNoiseDataGroup4[] =
{
    sNoiseData30,
    sNoiseData36,
    sNoiseData32,
    sNoiseData33,
    sNoiseData34,
    sNoiseData45,
    sNoiseData35,
    sNoiseData47,
    sNoiseData48,
    sNoiseData49,
    sNoiseData410,
    sNoiseData311,
    sNoiseData412
};

static const u8 *const sNoiseDataGroup5[] =
{
    sNoiseData00,
    sNoiseData110,
    sNoiseData111,
    sNoiseData112,
    sNoiseData37,
    sNoiseData38,
    sNoiseData39,
    sNoiseData05,
    sNoiseData06,
    sNoiseData412,
    sNoiseData33,
    sNoiseData32,
    sNoiseData311
};

// A simple table pointing to each of the sample groups
static const u8 *const *const sNoiseDataGroupTable[] =
{
    sNoiseDataGroup0,
    sNoiseDataGroup1,
    sNoiseDataGroup2,
    sNoiseDataGroup3,
    sNoiseDataGroup4,
    sNoiseDataGroup5
};
