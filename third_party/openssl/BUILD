load("@rules_foreign_cc//foreign_cc:defs.bzl", "configure_make")

configure_make(
    name = "openssl",
    lib_source = "@openssl_src//:all",
    configure_options = [
        "./Configure",
        "linux-x86_64",
        "no-shared",
    ],
    build_args = ["-j8"],
    visibility = ["//visibility:public"],
)
