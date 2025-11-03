# Take base image to run our application
FROM golang:1.23

# set a working directory to run our application
WORKDIR /app

# copy all the file to run the application that are needed
COPY . .

# run the commands required to setup our project
RUN go build -o rename

# cmd is used to keep the container in running state
CMD ["./rename"]