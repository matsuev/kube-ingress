FROM golang:1.25.4-alpine AS builder

WORKDIR /app

COPY ./go.mod .

COPY ./cmd/app2/main.go .

RUN go mod tidy

RUN go build -o kubeinfo

#Stage 2

FROM alpine:3.22

WORKDIR /app

COPY --from=builder /app/kubeinfo .

CMD ["/app/kubeinfo"]