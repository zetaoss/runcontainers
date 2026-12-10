ARG IMAGE
FROM ${IMAGE}
# bob: kotlinc runbox.kt -include-runtime -d runbox.jar && java -jar runbox.jar (in /home/user01)
WORKDIR /home/user01
RUN echo 'fun main() { println(listOf(1, 2).sum()) }' > runbox.kt \
    && kotlinc runbox.kt -include-runtime -d runbox.jar 2>/dev/null && test "$(java -jar runbox.jar)" = 3
