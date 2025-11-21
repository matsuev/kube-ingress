FROM golang:1.25.4-alpine AS builder

WORKDIR /app

COPY ./go.mod .

COPY ./cmd/main.go .

RUN go mod tidy

RUN go build -o kubeapi

#Stage 2

FROM alpine:3.22

WORKDIR /app

COPY --from=builder /app/kubeapi .

CMD ["/app/kubeapi"]