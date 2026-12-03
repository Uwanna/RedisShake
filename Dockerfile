FROM dhi.io/golang:1.26-alpine AS builder
WORKDIR /app
COPY . .
RUN go mod download
RUN go build -o redis-shake ./cmd/redis-shake

FROM dhi.io/alpine-base:3.24-alpine3.24-dev
WORKDIR /app
COPY --from=builder /app/redis-shake .
# COPY shake_sync_env.toml .
# COPY shake_scan_env.toml .
# COPY entrypoint.sh .

# RUN chmod +x entrypoint.sh

# ENTRYPOINT ["/bin/sh", "entrypoint.sh"]

CMD ["./redis-shake", "config/redis-shake.toml"]