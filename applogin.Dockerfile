FROM golang:1.25.4-alpine AS builder

WORKDIR /app

COPY ./go.mod .

COPY ./cmd/app3/main.go .

RUN go mod tidy

RUN go build -o kubelogin

#Stage 2

FROM alpine:3.22

WORKDIR /app

COPY --from=builder /app/kubelogin .

CMD ["/app/kubelogin"]