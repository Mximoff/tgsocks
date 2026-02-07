FROM ubuntu:22.04

RUN apt-get update && \
    apt-get install -y dante-server && \
    apt-get clean

COPY danted.conf /etc/danted.conf

EXPOSE 1081

CMD ["danted", "-f", "/etc/danted.conf"]
