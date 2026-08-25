FROM golang:1.22
WORKDIR /app
COPY . .
RUN go mod download
ADD --chmod=755 https://github.com/seal-community/cli/releases/download/latest/seal-linux-amd64-latest seal
ENV SEAL_PROJECT="gotemplate"
RUN --mount=type=secret,id=SEAL_TOKEN export SEAL_TOKEN=$(cat /run/secrets/SEAL_TOKEN) && ./seal fix --mode remote go.mod --remove-cli
RUN go build -o app ./...
ENTRYPOINT ["/app/app"]
