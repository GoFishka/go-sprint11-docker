FROM golang:1.25.5

WORKDIR /app

COPY . .

RUN go mod tidy

RUN go mod download

RUN CGO_ENABLED=0 GOOS=linux GOARCH=amd64 go build -o /go_app_parcel

CMD ["/go_app_parcel"]