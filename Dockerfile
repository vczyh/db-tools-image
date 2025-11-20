FROM mongo:latest AS mongo-source

# ==========================================
FROM debian:bookworm-slim

LABEL maintainer="zhangeek@qq.com"
LABEL description="A lightweight database testing and benchmarking toolbox"

ENV DEBIAN_FRONTEND=noninteractive

# 包含工具说明：
# - sysbench: 通用及MySQL压力测试
# - postgresql-client: 包含 psql 客户端和 pgbench (PG压测神器)
# - mariadb-client: 包含 mysql 客户端 (兼容 MySQL Server)
# - redis-tools: 包含 redis-cli 和 redis-benchmark
# - wrk: 高性能 HTTP 压测工具 (常用于测试数据库驱动的API)
# - iputils-ping, dnsutils, net-tools: 网络连通性排查
# - curl, wget, jq: API 测试与 JSON 处理
RUN apt-get update && apt-get install -y --no-install-recommends \
    ca-certificates \
    curl \
    wget \
    jq \
    vim \
    git \
    iputils-ping \
    dnsutils \
    net-tools \
    sysbench \
    postgresql-client \
    mariadb-client \
    redis-tools \
    wrk \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/*

COPY --from=mongo-source /usr/bin/mongosh /usr/local/bin/mongosh


WORKDIR /workspace

CMD ["/bin/bash"]