package al

when ODIN_OS == .Windows {
    foreign import al "openal32.lib"
}
when ODIN_OS == .Darwin {
    @(require)
    @(extra_linker_flags="-framework CoreAudio -framework AudioToolbox -framework CoreFoundation -lc++")
    foreign import al "../lib/libopenal.a"
}
when ODIN_OS == .Linux {
    foreign import al "system:libopenal.so"
}

INVALID :i32: -1;
NONE :i32: 0;
FALSE :i32: 0;
TRUE :i32: 1;
SOURCE_RELATIVE :i32: 0x202;
CONE_INNER_ANGLE :i32: 0x1001;
CONE_OUTER_ANGLE :i32: 0x1002;
PITCH :i32: 0x1003;
POSITION :i32: 0x1004;
DIRECTION :i32: 0x1005;
VELOCITY :i32: 0x1006;
LOOPING :i32: 0x1007;
BUFFER :i32: 0x1009;
GAIN :i32: 0x100A;
MIN_GAIN :i32: 0x100D;
MAX_GAIN :i32: 0x100E;
ORIENTATION :i32: 0x100F;
CHANNEL_MASK :i32: 0x3000;
SOURCE_STATE :i32: 0x1010;
INITIAL :i32: 0x1011;
PLAYING :i32: 0x1012;
PAUSED :i32: 0x1013;
STOPPED :i32: 0x1014;
BUFFERS_QUEUED :i32: 0x1015;
BUFFERS_PROCESSED :i32: 0x1016;
SEC_OFFSET :i32: 0x1024;
SAMPLE_OFFSET :i32: 0x1025;
BYTE_OFFSET :i32: 0x1026;
SOURCE_TYPE :i32: 0x1027;
STATIC :i32: 0x1028;
STREAMING :i32: 0x1029;
UNDETERMINED :i32: 0x1030;
FORMAT_MONO8 :i32: 0x1100;
FORMAT_MONO16 :i32: 0x1101;
FORMAT_STEREO8 :i32: 0x1102;
FORMAT_STEREO16 :i32: 0x1103;
REFERENCE_DISTANCE :i32: 0x1020;
ROLLOFF_FACTOR :i32: 0x1021;
CONE_OUTER_GAIN :i32: 0x1022;
MAX_DISTANCE :i32: 0x1023;
FREQUENCY :i32: 0x2001;
BITS :i32: 0x2002;
CHANNELS :i32: 0x2003;
SIZE :i32: 0x2004;
UNUSED :i32: 0x2010;
PENDING :i32: 0x2011;
PROCESSED :i32: 0x2012;
NO_ERROR :i32: FALSE;
INVALID_NAME :i32: 0xA001;
ILLEGAL_ENUM :i32: 0xA002;
INVALID_ENUM :i32: 0xA002;
INVALID_VALUE :i32: 0xA003;
ILLEGAL_COMMAND :i32: 0xA004;
INVALID_OPERATION :i32: 0xA004;
OUT_OF_MEMORY :i32: 0xA005;
VENDOR :i32: 0xB001;
VERSION :i32: 0xB002;
RENDERER :i32: 0xB003;
EXTENSIONS :i32: 0xB004;
DOPPLER_FACTOR :i32: 0xC000;
DOPPLER_VELOCITY :i32: 0xC001;
SPEED_OF_SOUND :i32: 0xC003;
DISTANCE_MODEL :i32: 0xD000;
INVERSE_DISTANCE :i32: 0xD001;
INVERSE_DISTANCE_CLAMPED :i32: 0xD002;
LINEAR_DISTANCE :i32: 0xD003;
LINEAR_DISTANCE_CLAMPED :i32: 0xD004;
EXPONENT_DISTANCE :i32: 0xD005;
EXPONENT_DISTANCE_CLAMPED :i32: 0xD006;



@(link_prefix="al", default_calling_convention="c") 
foreign al {
    @(link_name="alEnable") enable :: proc(capability: i32) ---   
    @(link_name="alDisable") disable :: proc(capability: i32) ---
    @(link_name="alIsEnabled") is_enabled :: proc(capability: i32) -> b8 ---
    @(link_name="alGetString") get_string :: proc(param: i32) -> cstring ---
    @(link_name="alGetBooleanv") get_booleanv :: proc(param: i32, data: ^b8) ---    
    @(link_name="alGetIntegerv") get_integerv :: proc(param: i32, data: ^i32) ---
    @(link_name="alGetFloatv") get_floatv :: proc(param: i32, data: ^f32) ---
    @(link_name="alGetDoublev") get_doublev :: proc(param: i32, data: ^f64) ---
    @(link_name="alGetBoolean") get_boolean :: proc(param: i32) -> b8 ---
    @(link_name="alGetInteger") get_integer :: proc(param: i32) -> i32 ---
    @(link_name="alGetFloat") get_float :: proc(param: i32) -> f32 ---
    @(link_name="alGetDouble") get_double :: proc(param: i32) -> f64 ---
    @(link_name="alGetError") get_error :: proc() -> i32 ---
    @(link_name="alIsExtensionPresent") is_extension_present :: proc(extname: cstring) -> b8 ---
    @(link_name="alGetProcAddress") get_proc_address :: proc(fname: cstring) -> proc() ---
    @(link_name="alGetEnumValue") get_enum_value :: proc(ename: cstring) -> i32 ---
    @(link_name="alListenerf") listenerf :: proc(param: i32, value: f32) ---
    @(link_name="alListener3f") listener3f :: proc(param: i32, value1: f32, value2: f32, value3: f32) ---
    @(link_name="alListenerfv") listenerfv :: proc(param: i32, values: ^f32) ---
    @(link_name="alGetListenerf") get_listenerf :: proc(param: i32, value: ^f32) ---
    @(link_name="alGetListener3f") get_listener3f :: proc(param: i32, value1: ^f32, value2: ^f32, value3: ^f32) ---
    @(link_name="alGetListenerfv") get_listenerfv :: proc(param: i32, values: ^f32) ---
    @(link_name="alGenSources") gen_sources :: proc(n: i32, sources: ^u32) ---
    @(link_name="alDeleteSources") delete_sources :: proc(n: i32, sources: ^u32) ---
    @(link_name="alIsSource") is_source :: proc(sid: u32) -> b8 ---
    @(link_name="alSourcef") sourcef :: proc(sid: u32, param: i32, value: f32) ---
    @(link_name="alSource3f") source3f :: proc(sid: u32, param: i32, value1: f32, value2: f32, value3: f32) ---
    @(link_name="alSourcefv") sourcefv :: proc(sid: u32, param: i32, values: ^f32) ---
    @(link_name="alSourcei") sourcei :: proc(sid: u32, param: i32, value: i32) ---
    @(link_name="alSource3i") source3i :: proc(sid: u32, param: i32, value1: i32, value2: i32, value3: i32) ---
    @(link_name="alSourceiv") sourceiv :: proc(sid: u32, param: i32, values: ^i32) ---
    @(link_name="alGetSourcef") get_sourcef :: proc(sid: u32, param: i32, value: ^f32) ---
    @(link_name="alGetSource3f") get_source3f :: proc(sid: u32, param: i32, value1: ^f32, value2: ^f32, value3: ^f32) ---
    @(link_name="alGetSourcefv") get_sourcefv :: proc(sid: u32, param: i32, values: ^f32) ---
    @(link_name="alGetSourcei") get_sourcei :: proc(sid: u32, param: i32, value: ^i32) ---
    @(link_name="alGetSource3i") get_source3i :: proc(sid: u32, param: i32, value1: ^i32, value2: ^i32, value3: ^i32) ---
    @(link_name="alGetSourceiv") get_sourceiv :: proc(sid: u32, param: i32, values: ^i32) ---
    @(link_name="alSourcePlayv") source_playv :: proc(n: i32, sids: ^u32) ---
    @(link_name="alSourceStopv") source_stopv :: proc(n: i32, sids: ^u32) ---
    @(link_name="alSourceRewindv") source_rewindv :: proc(n: i32, sids: ^u32) ---
    @(link_name="alSourcePausev") source_pausev :: proc(n: i32, sids: ^u32) ---
    @(link_name="alSourcePlay") source_play :: proc(sid: u32) ---
    @(link_name="alSourceStop") source_stop :: proc(sid: u32) ---
    @(link_name="alSourceRewind") source_rewind :: proc(sid: u32) ---
    @(link_name="alSourcePause") source_pause :: proc(sid: u32) ---
    @(link_name="alSourceQueueBuffers") source_queue_buffers :: proc(sid: u32, num_entries: i32, bids: ^u32) ---
    @(link_name="alSourceUnqueueBuffers") source_unqueue_buffers :: proc(sid: u32, num_entries: i32, bids: ^u32) ---
    @(link_name="alGenBuffers") gen_buffers :: proc(n: i32, buffers: ^u32) ---
    @(link_name="alDeleteBuffers") delete_buffers :: proc(n: i32, buffers: ^u32) ---
    @(link_name="alIsBuffer") is_buffer :: proc(bid: u32) -> b8 ---
    @(link_name="alBufferData") buffer_data :: proc(bid: u32, format: i32, data: rawptr, size: i32, freq: i32) ---
    @(link_name="alBufferf") bufferf :: proc(bid: u32, param: i32, value: f32) ---
    @(link_name="alBuffer3f") buffer3f :: proc(bid: u32, param: i32, value1: f32, value2: f32, value3: f32) ---
    @(link_name="alBufferfv") bufferfv :: proc(bid: u32, param: i32, values: ^f32) ---
    @(link_name="alBufferi") bufferi :: proc(bid: u32, param: i32, value: i32) ---
    @(link_name="alBuffer3i") buffer3i :: proc(bid: u32, param: i32, value1: i32, value2: i32, value3: i32) ---
    @(link_name="alBufferiv") bufferiv :: proc(bid: u32, param: i32, values: ^i32) ---
    @(link_name="alGetBufferf") get_bufferf :: proc(bid: u32, param: i32, value: ^f32) ---
    @(link_name="alGetBuffer3f") get_buffer3f :: proc(bid: u32, param: i32, value1: ^f32, value2: ^f32, value3: ^f32) ---
    @(link_name="alGetBufferfv") get_bufferfv :: proc(bid: u32, param: i32, values: ^f32) ---
    @(link_name="alGetBufferi") get_bufferi :: proc(bid: u32, param: i32, value: ^i32) ---
    @(link_name="alGetBuffer3i") get_buffer3i :: proc(bid: u32, param: i32, value1: ^i32, value2: ^i32, value3: ^i32) ---
    @(link_name="alGetBufferiv") get_bufferiv :: proc(bid: u32, param: i32, values: ^i32) ---
    @(link_name="alDopplerFactor") doppler_factor :: proc(value: f32) ---
    @(link_name="alDopplerVelocity") doppler_velocity :: proc(value: f32) ---
    @(link_name="alSpeedOfSound") speed_of_sound :: proc(value: f32) ---
    @(link_name="alDistanceModel") distance_model :: proc(value: i32) ---
}