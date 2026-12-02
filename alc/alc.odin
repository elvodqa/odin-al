package alc

when ODIN_OS == .Windows {
    foreign import alc "openal32.lib"
}
when ODIN_OS == .Darwin {
    foreign import alc "../lib/libopenal.a"
}
when ODIN_OS == .Linux {
    foreign import alc "system:libopenal.so"
}

FALSE                            :i32: 0
TRUE                             :i32: 1
FREQUENCY                        :i32: 0x1007
REFRESH                          :i32: 0x1008
SYNC                             :i32: 0x1009
MONO_SOURCES                     :i32: 0x1010
STEREO_SOURCES                   :i32: 0x1011
NO_ERROR                         :i32: FALSE
INVALID_DEVICE                   :i32: 0xA001
INVALID_CONTEXT                  :i32: 0xA002
INVALID_ENUM                     :i32: 0xA003
INVALID_VALUE                    :i32: 0xA004
OUT_OF_MEMORY                    :i32: 0xA005
DEFAULT_DEVICE_SPECIFIER         :i32: 0x1004
DEVICE_SPECIFIER                 :i32: 0x1005
EXTENSIONS                       :i32: 0x1006
MAJOR_VERSION                    :i32: 0x1000
MINOR_VERSION                    :i32: 0x1001
ATTRIBUTES_SIZE                  :i32: 0x1002
ALL_ATTRIBUTES                   :i32: 0x1003
DEFAULT_ALL_DEVICES_SPECIFIER    :i32: 0x1012
ALL_DEVICES_SPECIFIER            :i32: 0x1013
CAPTURE_DEVICE_SPECIFIER         :i32: 0x310
CAPTURE_DEFAULT_DEVICE_SPECIFIER :i32: 0x311
CAPTURE_SAMPLES                  :i32: 0x312

Device  :: distinct rawptr;
Context :: distinct rawptr;


@(default_calling_convention="c") 
foreign alc {
    @(link_name="alcCreateContext") create_context :: proc(device: Device, attrlist: ^i32) -> Context ---
    @(link_name="alcMakeContextCurrent") make_context_current :: proc(ctx: Context) -> i32 ---
    @(link_name="alcProcessContext") process_context :: proc(ctx: Context) ---
    @(link_name="alcSuspendContext") suspend_context :: proc(ctx: Context) ---
    @(link_name="alcDestroyContext") destroy_context :: proc(ctx: Context) ---
    @(link_name="alcGetCurrentContext") get_current_context :: proc() -> Context ---
    @(link_name="alcGetContextsDevice") get_contexts_device :: proc(ctx: Context) -> Device ---
    @(link_name="alcOpenDevice") open_device :: proc(devicename: ^u8) -> Device ---
    @(link_name="alcCloseDevice") close_device :: proc(device: Device) ---
    @(link_name="alcGetError") get_error :: proc(device: Device) -> i32 ---
    @(link_name="alcIsExtensionPresent") is_extension_present :: proc(device: Device, extname: ^u8) -> b8 ---
    @(link_name="alcGetProcAddress") get_proc_address :: proc(device: Device, funcname: ^u8) -> ^u8 ---
    @(link_name="alcGetEnumValue") get_enum_value :: proc(device: Device, enumname: ^u8) -> i32 ---
    @(link_name="alcGetString") get_string :: proc(device: Device, param: i32) -> ^u8 ---
    @(link_name="alcGetIntegerv") get_integerv :: proc(device: Device, param: i32, size: i32, data: ^i32) ---
    @(link_name="alcCaptureOpenDevice") capture_open_device :: proc(devicename: ^u8, frequency: u32, format: i32, buffersize: i32) -> Device ---
    @(link_name="alcCaptureCloseDevice") capture_close_device :: proc(device: Device) ---
    @(link_name="alcCaptureStart") capture_start :: proc(device: Device) ---
    @(link_name="alcCaptureStop") capture_stop :: proc(device: Device) ---
    @(link_name="alcCaptureSamples") capture_samples :: proc(device: Device, buffer: ^u8, samples: i32) ---
}
