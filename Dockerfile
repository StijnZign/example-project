FROM debian:trixie-slim

# Install OS-dependencies.
RUN apt-get update && apt-get install -y \
    build-essential \
    clang-format \
    cppcheck \
    cmake \
    curl \
    git \
    locales \
    gnupg \
    ninja-build \
    pkg-config \
    python3 \
    python3-pip \
    python-is-python3 \
    tar \
    rsync \
    sudo \
    protobuf-compiler \
    gcc-mingw-w64 \
    && rm -rf /var/lib/apt/lists/*

# Add bazel to apt repository and install it
RUN curl -fsSL https://bazel.build/bazel-release.pub.gpg | gpg --dearmor > /usr/share/keyrings/bazel-archive-keyring.gpg \
        && echo "deb [arch=amd64 signed-by=/usr/share/keyrings/bazel-archive-keyring.gpg] https://storage.googleapis.com/bazel-apt stable jdk1.8" | tee /etc/apt/sources.list.d/bazel.list

RUN apt-get update && apt-get install -y \
        bazel-7.6.1 \
        && rm -rf /var/lib/apt/lists/* \
        && ln -s /usr/bin/bazel-7.6.1 /usr/bin/bazel
