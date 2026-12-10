FROM gradle:9.9.3-jdk25-resolute

# renovate: datasource=github-releases depName=JetBrains/kotlin extractVersion=^v(?<version>.+)$
ARG KOTLIN_VERSION=2.5.0
RUN set -eux \
    && useradd -m -d /home/user01 user01 \
    && mkdir /demo \
    && chown -R user01:user01 /demo \
    && curl -fsSLo /tmp/kotlinc.zip "https://github.com/JetBrains/kotlin/releases/download/v${KOTLIN_VERSION}/kotlin-compiler-${KOTLIN_VERSION}.zip" \
    && unzip -q /tmp/kotlinc.zip -d /opt/ \
    && rm -f /tmp/kotlinc.zip

ENV PATH=$PATH:/opt/kotlinc/bin
USER user01
WORKDIR /demo
