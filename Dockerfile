
FROM ubuntu:24.04 AS builder

ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update && apt-get install -y \
    git cmake build-essential libcurl4-openssl-dev \
    && rm -rf /var/lib/apt/lists/*

RUN git clone https://github.com/ggml-org/llama.cpp.git /llama.cpp

RUN cmake -S /llama.cpp -B /llama.cpp/build \
    -DCMAKE_BUILD_TYPE=Release \
    -DLLAMA_BUILD_SERVER=ON \
    -DGGML_NATIVE=OFF

RUN cmake --build /llama.cpp/build --config Release -j1

FROM ubuntu:24.04

RUN apt-get update && apt-get install -y \
    libgomp1 libcurl4 \
    && rm -rf /var/lib/apt/lists/*

COPY --from=builder /llama.cpp/build/bin/llama-server /usr/local/bin/llama-server

RUN mkdir -p /models

ADD https://huggingface.co/bartowski/SmolLM2-360M-Instruct-GGUF/resolve/main/SmolLM2-360M-Instruct-Q4_K_S.gguf?download=true /models/model.gguf

COPY start.sh /start.sh

RUN sed -i 's/\r$//' /start.sh && chmod +x /start.sh

ENV PORT=10000
EXPOSE 10000

CMD ["/bin/bash", "/start.sh"]
