# syntax=docker/dockerfile:1

ARG GO_VERSION=1.26.2

FROM golang:${GO_VERSION}-alpine AS build
WORKDIR /src

COPY go.mod go.sum ./
RUN go mod download

COPY *.go ./
COPY index.html ./
RUN CGO_ENABLED=0 GOOS=linux go build -trimpath -ldflags="-s -w" -o /out/go-channel .

FROM alpine:3.22
RUN apk add --no-cache ca-certificates \
    && addgroup -S gochat \
    && adduser -S gochat -G gochat \
    && mkdir -p /app/uploads \
    && chown -R gochat:gochat /app

WORKDIR /app
COPY --from=build /out/go-channel /app/go-channel
COPY --from=build /src/index.html /app/index.html

ENV CHAT_ADDR=0.0.0.0:8080
EXPOSE 8080
VOLUME ["/app/uploads"]

USER gochat
ENTRYPOINT ["/app/go-channel"]
