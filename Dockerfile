# .devcontainer/Dockerfile
FROM ubuntu:22.04
# تثبيت الأدوات الأساسية فقط
RUN apt-get update && export DEBIAN_FRONTEND=noninteractive \
    && apt-get -y install --no-install-recommends \
    git \
    curl \
    wget \
    ... # أضف أي أدوات أخرى تحتاجها للاب
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/*
WORKDIR /workspace
