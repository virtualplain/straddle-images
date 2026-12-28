go version
gopls version
mkdir project && cd project
go mod init example.com/project
printf 'package main\n\n// int three(void) { return 3; }\nimport "C"\n\nimport "rsc.io/quote"\n\nfunc main() { println(quote.Hello(), C.three()) }\n' >main.go
go mod tidy
go run .
go test -race ./...
golangci-lint run
go install golang.org/x/tools/cmd/stringer@latest
command -v stringer
