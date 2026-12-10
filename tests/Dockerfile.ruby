ARG IMAGE
FROM ${IMAGE}
# bob: ruby runbox.rb
RUN echo 'require "json"; puts JSON.generate({"a" => [1, 2].sum})' > runbox.rb && test "$(ruby runbox.rb)" = '{"a":3}'
