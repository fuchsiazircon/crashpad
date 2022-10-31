"""Inclusion entries needed for compat headers."""

CRASHPAD_COMPAT_INCLUDES_COPTS_MACOS = [
    "-Ithird_party/crashpad/compat/mac",
]

CRASHPAD_COMPAT_INCLUDES_COPTS_IOS = [
    "-Ithird_party/crashpad/compat/mac",
    "-Ithird_party/crashpad/compat/ios",
]

CRASHPAD_COMPAT_INCLUDES_COPTS_ANDROID = [
    "-Ithird_party/crashpad/compat/linux",
    "-Ithird_party/crashpad/compat/android",
]

CRASHPAD_COMPAT_INCLUDES_COPTS_DEFAULT = [
    "-Ithird_party/crashpad/compat/linux",
]

CRASHPAD_COMPAT_INCLUDES_COPTS = select({
    "//build/bazel/platforms/os:mac": CRASHPAD_COMPAT_INCLUDES_COPTS_MACOS,
    "//conditions:default": CRASHPAD_COMPAT_INCLUDES_COPTS_DEFAULT,
})
