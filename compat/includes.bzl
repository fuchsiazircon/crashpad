"""Inclusion entries needed for compat headers."""

CRASHPAD_COMPAT_INCLUDES_COPTS_MACOS = [
    "-Ithird_party/crashpad/crashpad/compat/mac",
]

CRASHPAD_COMPAT_INCLUDES_COPTS_IOS = [
    "-Ithird_party/crashpad/crashpad/compat/mac",
    "-Ithird_party/crashpad/crashpad/compat/ios",
]

CRASHPAD_COMPAT_INCLUDES_COPTS_ANDROID = [
    "-Ithird_party/crashpad/crashpad/compat/linux",
    "-Ithird_party/crashpad/crashpad/compat/android",
]

CRASHPAD_COMPAT_INCLUDES_COPTS_DEFAULT = [
    "-Ithird_party/crashpad/crashpad/compat/linux",
]

CRASHPAD_COMPAT_INCLUDES_COPTS = select({
    "//tools/cc_target_os:platform_macos": CRASHPAD_COMPAT_INCLUDES_COPTS_MACOS,
    "//tools/cc_target_os:platform_ios": CRASHPAD_COMPAT_INCLUDES_COPTS_IOS,
    "//tools/cc_target_os:windows": [],
    "//tools/cc_target_os:android": CRASHPAD_COMPAT_INCLUDES_COPTS_ANDROID,
    "//conditions:default": CRASHPAD_COMPAT_INCLUDES_COPTS_DEFAULT,
})
