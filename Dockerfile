FROM golang:1.23


WORKDIR /app1

COPY go.mod go.sum ./

RUN go mod download

COPY *.go ./

RUN CGO_ENABLED=0 GOOS=linux GOARCH=amd64 go build -o /my_app1

CMD ["/my_app1"]