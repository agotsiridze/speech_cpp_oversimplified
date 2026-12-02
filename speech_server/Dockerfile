ARG CUDA_VERSION=13.3.0
FROM nvidia/cuda:${CUDA_VERSION}-devel-ubuntu22.04 AS builder

RUN apt-get update && apt-get install -y --no-install-recommends \
    git cmake build-essential curl ca-certificates libcurl4-openssl-dev \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /src
RUN git clone --recurse-submodules https://github.com/nyosegawa/speech.cpp.git . \
    && git log -1 --format=%cd

RUN cmake -S . -B build -DGGML_CUDA=ON -DCMAKE_CUDA_ARCHITECTURES=120 \
    -DCMAKE_BUILD_TYPE=Release \
    -DCMAKE_CUDA_COMPILER=/usr/local/cuda/bin/nvcc \
    -DCMAKE_EXE_LINKER_FLAGS="-L/usr/local/cuda/lib64/stubs -lcuda" \
    -DCMAKE_SHARED_LINKER_FLAGS="-L/usr/local/cuda/lib64/stubs -lcuda" \
    && cmake --build build --config Release -j$(nproc)

RUN mkdir /out && cp build/speech /out/ \
    && (find build -name '*.so*' -exec cp -P {} /out/ \; || true) \
    && test -f /out/speech || (echo "BUILD FAILED" && exit 1)

FROM nvidia/cuda:${CUDA_VERSION}-runtime-ubuntu22.04
ARG PORT
ENV LD_LIBRARY_PATH=/src:$LD_LIBRARY_PATH
RUN apt-get update && apt-get install -y --no-install-recommends \
    libgomp1 libstdc++6 ca-certificates aria2 \
    && rm -rf /var/lib/apt/lists/*
WORKDIR /src
COPY --from=builder /out/ /src/
ENV PATH=/src:$PATH
WORKDIR /app
EXPOSE ${PORT}
CMD ["tail", "-f", "/dev/null"]
