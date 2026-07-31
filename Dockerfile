# Step 1: Base Image
FROM alpine:latest

# Step 2: Set the working directory inside the container
WORKDIR /app

# Step 3: Copy files from host machine into the container
COPY . .

# Step 4: Specify the command to run when the container starts
CMD ["echo", "Hello, Captain! Container is up and running."]
