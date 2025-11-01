FROM ubuntu:22.04

# Updates & Compiler
RUN apt-get update && \
    DEBIAN_FRONTEND=noninteractive apt-get install -y \
    build-essential \
    clang \
    cmake \
    ninja-build \
    gdb \
    gcc \
    g++ \
    clang-tidy \
    libgtest-dev \
    libbenchmark-dev \
    git \
    python3 \
    python3-dev \
    python3-pip \
    pybind11-dev \
    && rm -rf /var/lib/apt/lists/*

# Tools to build python wheels
RUN pip3 install --upgrade pip && \
    pip3 install setuptools wheel scikit-build ninja

