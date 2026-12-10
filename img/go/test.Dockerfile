ARG IMAGE
FROM ${IMAGE}
# The modules and the standard library they use are in the build cache: otherwise every run compiles them,
# which takes many seconds and more processes than bob allows a run (PidsLimit 100).
RUN stale=$(go list -deps -f '{{if .Stale}}{{.ImportPath}}{{end}}' fmt github.com/gin-gonic/gin gorm.io/driver/sqlite) \
    && test -z "$stale" || { echo "not in the build cache: $stale" >&2; exit 1; }
# bob: go mod tidy > /dev/null 2>&1; go run runbox.go (in /go/src/m, with the modules the image fetched)
RUN printf '%s\n' 'package main' 'import ("fmt"; "github.com/google/uuid"; "gopkg.in/yaml.v3")' \
    'func main() { b, _ := yaml.Marshal(map[string]int{"a": 1}); fmt.Print(len(uuid.NewString()), " ", string(b)) }' > runbox.go \
    && go mod tidy > /dev/null 2>&1; test "$(go run runbox.go)" = "36 a: 1"
