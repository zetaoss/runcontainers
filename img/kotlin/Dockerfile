FROM gradle:9.9.3-jdk25-resolute

COPY build.gradle /tmp/kotlin-version.gradle
RUN set -eux \
    && useradd -m -d /home/user01 user01 \
    && mkdir /demo \
    && chown -R user01:user01 /demo \
    && v=$(sed -n "s/.*kotlin-stdlib:\([0-9][^']*\)'.*/\1/p" /tmp/kotlin-version.gradle) \
    && test -n "$v" \
    && curl -fsSLo /tmp/kotlinc.zip "https://github.com/JetBrains/kotlin/releases/download/v$v/kotlin-compiler-$v.zip" \
    && unzip -q /tmp/kotlinc.zip -d /opt/ \
    && rm -f /tmp/kotlinc.zip /tmp/kotlin-version.gradle

ENV PATH=$PATH:/opt/kotlinc/bin
USER user01
WORKDIR /demo
