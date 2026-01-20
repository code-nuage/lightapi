FROM debian:13

ENV DEBIAN_FRONTEND=noninteractive

WORKDIR /app

# System dependencies
RUN apt-get update && apt-get install -y --no-install-recommends \
    lua5.1 \
    luarocks \
    build-essential \
    libssl-dev \
    m4 \
    ca-certificates \
 && rm -rf /var/lib/apt/lists/*

# Copy rockspec first (Docker cache)
COPY rockspecs/lightapi-0.0-1.rockspec .

# Install Lua dependencies
RUN luarocks install lightapi-0.0-1.rockspec --only-deps

# Copy application source
COPY src/ ./src/

EXPOSE 8080

CMD ["lua", "src/main.lua"]
