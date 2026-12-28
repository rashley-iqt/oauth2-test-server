FROM rust:trixie AS builder
WORKDIR /app
COPY . .
RUN cargo build --release -p oauth2-test-server

FROM debian:trixie-slim
RUN apt-get update && apt-get install -y ca-certificates && rm -rf /var/lib/apt/lists/*
WORKDIR /app
COPY --from=builder /app/target/release/oauth2-test-server /usr/local/bin/oauth2-test-server

CMD ["/usr/local/bin/oauth2-test-server"]