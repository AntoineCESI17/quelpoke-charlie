FROM golang:1.27-alpine AS builder
WORKDIR /app
COPY . .
RUN go build -o app .

FROM alpine
COPY --from=builder /app/app .
CMD ["./app"]
