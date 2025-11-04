FROM ubuntu:22.04 AS builder

RUN apt-get update && \
    apt-get install -y build-essential && \
    apt-get clean

WORKDIR /work
ADD . .
RUN make

FROM toolmanp/ubuntu:22.04-zpoline
COPY --from=builder /work/sqlite-bench /usr/local/bin/sqlite-bench
