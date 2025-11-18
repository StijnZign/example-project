cc_binary(
    name = "example_program",
    srcs = ["src/main.c"],
)

cc_library(
    name = "openssl_lib",
    srcs = glob([
        "crypto/**/*.c",
        "ssl/**/*.c",
    ]),
    hdrs = glob(["include/**/*.h"]),
    includes = ["include"],
    copts = ["-Wall", "-O2"],
    visibility = ["//visibility:public"],
)

