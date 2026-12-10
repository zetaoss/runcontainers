FROM gradle:9.9.3-jdk25-resolute
RUN set -eux \
    && useradd -m -d /home/user01 user01 \
    && apt-get update && apt-get install -y --no-install-recommends \
    asciinema \
    fonts-nanum \
    && rm -rf /var/lib/apt/lists/* \
    && mkdir -p /demo/src /demo/bin
COPY build.gradle /demo/
RUN set -eux \
    && cd /demo \
    && for i in 1 2 3; do gradle --no-daemon getDeps && break; [ "$i" = 3 ] && exit 1; sleep 30; done \
    && rm -rf build .gradle \
    && chown -R user01:user01 /demo

USER user01
WORKDIR /demo
