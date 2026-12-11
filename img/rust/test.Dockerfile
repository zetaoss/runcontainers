ARG IMAGE
FROM ${IMAGE}
# bob: rustc --edition 2024 runbox.rs && ./runbox
RUN printf '%s\n' 'fn main() { let v: Vec<i32> = (1..=3).collect(); println!("{}", v.iter().sum::<i32>()); }' > runbox.rs \
    && rustc --edition 2024 runbox.rs && test "$(./runbox)" = 6
