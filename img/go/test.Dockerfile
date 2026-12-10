ARG IMAGE
FROM ${IMAGE}
# bob: go mod tidy > /dev/null 2>&1; go run runbox.go (in /go/src/m, with the modules the image fetched)
RUN printf '%s\n' 'package main' 'import ("fmt"; "github.com/google/uuid"; "gopkg.in/yaml.v3")' \
    'func main() { b, _ := yaml.Marshal(map[string]int{"a": 1}); fmt.Print(len(uuid.NewString()), " ", string(b)) }' > runbox.go \
    && go mod tidy > /dev/null 2>&1; test "$(go run runbox.go)" = "36 a: 1"
