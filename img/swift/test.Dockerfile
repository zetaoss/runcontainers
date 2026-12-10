ARG IMAGE
FROM ${IMAGE}
# bob does not run swift yet; this checks that a program compiles and runs.
RUN echo 'print([1, 2].reduce(0, +))' > runbox.swift && swiftc runbox.swift -o runbox && test "$(./runbox)" = 3
