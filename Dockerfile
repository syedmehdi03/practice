FROM golang:1.26-trixie AS build

WORKDIR /build/src

COPY go.mod go.sum /build/src/
RUN go mod download

COPY . .
RUN CGO_ENABLED=0 go build -trimpath -ldflags=-s -o binary .

# stage 2
FROM scratch

USER 1000:1000

COPY --from=build /build/src/binary /build/src/binary

ENTRYPOINT [ "/build/src/binary" ]
