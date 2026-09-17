https://roadmap.sh/projects/basic-dockerfile


# Basic Dockerfile

A beginner-level Docker project to understand how to create a Docker image using a `Dockerfile`, build the image, and run a Docker container.

The container uses **Alpine Linux** as the base image and prints:

```text
Hello, Captain!
```

before exiting.

---

## 🎯 Project Objective

The main objective is to understand the basic Docker image-building process.

You will learn:

* What Docker is
* What a Dockerfile is
* Docker image vs container
* `FROM` instruction
* `CMD` instruction
* Building an image
* Running a container
* Checking images and containers
* Removing Docker resources
* Basic Docker troubleshooting

---

# 🏗️ Project Architecture

```text
                Dockerfile
                     |
                     |
                     v
              docker build
                     |
                     v
             Docker Image
          hello-captain:latest
                     |
                     |
                     v
               docker run
                     |
                     v
              Docker Container
                     |
                     v
          Hello, Captain!
                     |
                     v
                  Exit
```

---

# 📁 Project Structure

The project should contain:

```text
dockerdockerfilelinuxdevops/
│
├── Dockerfile
└── README.md
```

The `Dockerfile` must be in the **root directory**.

---

# 🐳 What is Docker?

Docker is a containerization platform used to package applications and their dependencies into lightweight, portable containers.

Instead of installing an application and all its dependencies directly on a server, we can package the application into a Docker image.

For example:

```text
Application
     +
Dependencies
     +
Configuration
     |
     v
Docker Image
     |
     v
Docker Container
```

---

# 📦 What is a Docker Image?

A Docker image is a read-only template used to create containers.

Example:

```text
alpine:latest
```

is a Docker image based on Alpine Linux.

We can create our own image:

```text
hello-captain:latest
```

---

# 🚢 What is a Docker Container?

A container is a running instance of a Docker image.

For example:

```bash
docker run hello-captain
```

creates a container from:

```text
hello-captain
```

The relationship is:

```text
Docker Image
     |
     | docker run
     v
Docker Container
```

---

# 📄 What is a Dockerfile?

A Dockerfile is a text file containing instructions used by Docker to build an image.

Example:

```dockerfile
FROM alpine:latest
CMD ["echo", "Hello, Captain!"]
```

Docker reads the Dockerfile from top to bottom and creates image layers based on its instructions.

---

# 🔧 Requirements

The project has three important requirements.

### Requirement 1

The file must be named:

```text
Dockerfile
```

Not:

```text
Dockerfile.txt
dockerfile.txt
mydockerfile
```

### Requirement 2

The Dockerfile must be in the project root:

```text
dockerdockerfilelinuxdevops/
└── Dockerfile
```

### Requirement 3

The base image must be:

```text
alpine:latest
```

---

# 1. Install Docker

If Docker is already installed, verify it:

```bash
docker --version
```

Example:

```text
Docker version 28.x.x
```

Check Docker service:

```bash
sudo systemctl status docker
```

On systems using systemd, start Docker if required:

```bash
sudo systemctl start docker
```

Enable Docker at boot:

```bash
sudo systemctl enable docker
```

Test Docker:

```bash
sudo docker run hello-world
```

---

# 2. Create the Project Directory

Create the project:

```bash
mkdir dockerdockerfilelinuxdevops
```

Move into it:

```bash
cd dockerdockerfilelinuxdevops
```

Check the directory:

```bash
pwd
```

---

# 3. Create the Dockerfile

Create a file named exactly:

```text
Dockerfile
```

Using Linux:

```bash
touch Dockerfile
```

Open it:

```bash
nano Dockerfile
```

---

# 4. Write the Dockerfile

Add:

```dockerfile
FROM alpine:latest

CMD ["echo", "Hello, Captain!"]
```

Save the file.

---

# 🧠 Dockerfile Explanation

There are two instructions in the example above:

```dockerfile
FROM alpine:latest

CMD ["echo", "Hello, Captain!"]
```

Let's understand them.

---

## `FROM`

```dockerfile
FROM alpine:latest
```

`FROM` defines the base image for the Docker image.

Here we are using:

```text
alpine:latest
```

Alpine Linux is a small Linux distribution commonly used for lightweight containers.

The image name contains:

```text
alpine:latest
  │       │
  │       └── Tag
  │
  └────────── Image name
```

### Image

```text
alpine
```

### Tag

```text
latest
```

Therefore:

```text
alpine:latest
```

means the `latest` tagged version of the Alpine image.

---

# `CMD`

```dockerfile
CMD ["echo", "Hello, Captain!"]
```

`CMD` defines the default command that runs when the container starts.

It executes:

```bash
echo "Hello, Captain!"
```

Therefore the container prints:

```text
Hello, Captain!
```

and then exits.

---

# 🤔 Why Does the Container Exit?

This is important for beginners.

The command:

```bash
echo "Hello, Captain!"
```

runs once.

After `echo` finishes, there is no more foreground process.

Therefore the container exits.

This is expected behavior.

```text
Container starts
      |
      v
echo "Hello, Captain!"
      |
      v
Print message
      |
      v
Command finishes
      |
      v
Container exits
```

Check the container:

```bash
docker ps
```

You won't see it because it is no longer running.

But:

```bash
docker ps -a
```

will show the stopped container.

---

# 5. Build the Docker Image

From the project directory:

```bash
docker build -t hello-captain .
```

Explanation:

```text
docker build
```

Build a Docker image.

```text
-t hello-captain
```

Assign the image name:

```text
hello-captain
```

```text
.
```

Use the current directory as the Docker build context.

Docker looks for:

```text
./Dockerfile
```

---

# 🔍 Build Process

You may see output similar to:

```text
[+] Building ...
 => [internal] load build definition from Dockerfile
 => [internal] load metadata for alpine:latest
 => [1/1] FROM alpine:latest
 => exporting to image
 => naming to docker.io/library/hello-captain
```

The important result is that the image is created successfully.

---

# 6. List Docker Images

Run:

```bash
docker images
```

or:

```bash
docker image ls
```

You should see:

```text
REPOSITORY       TAG       IMAGE ID       CREATED        SIZE
hello-captain    latest    xxxxxxxx       ...            ...
alpine           latest    xxxxxxxx       ...            ...
```

---

# 7. Run the Docker Container

Run:

```bash
docker run hello-captain
```

Expected output:

```text
Hello, Captain!
```

The container then exits.

---

# 8. Run with `--rm`

You can automatically remove the container after it exits:

```bash
docker run --rm hello-captain
```

Expected:

```text
Hello, Captain!
```

The container is automatically deleted after execution.

---

# 9. Check Running Containers

Run:

```bash
docker ps
```

Because the `echo` command has finished, there will be no running container.

---

# 10. Check All Containers

Run:

```bash
docker ps -a
```

You may see:

```text
CONTAINER ID   IMAGE            COMMAND                  STATUS
abc123         hello-captain    "echo 'Hello, Captain!'" Exited
```

This demonstrates an important Docker concept:

> A container exists only while its main process is running.

---

# 11. View Container Logs

Find the container:

```bash
docker ps -a
```

Then:

```bash
docker logs <CONTAINER_ID>
```

Example:

```bash
docker logs abc123
```

Output:

```text
Hello, Captain!
```

---

# 12. Inspect the Docker Image

Run:

```bash
docker inspect hello-captain
```

This displays detailed information about the image.

You can also inspect the image history:

```bash
docker history hello-captain
```

This helps you understand how Docker created the image layers.

---

# 13. Check Dockerfile

Display the file:

```bash
cat Dockerfile
```

Expected:

```dockerfile
FROM alpine:latest

CMD ["echo", "Hello, Captain!"]
```

---

# 🧪 Project Testing

Run the following test:

```bash
docker build -t hello-captain .
```

Then:

```bash
docker run --rm hello-captain
```

Expected:

```text
Hello, Captain!
```

This confirms that:

* Dockerfile exists
* Dockerfile is valid
* Alpine image can be pulled
* Docker image can be built
* Container can be started
* CMD executes correctly

---

# 🔍 Verify the Base Image

Run:

```bash
docker image inspect hello-captain
```

The image should be based on Alpine.

You can also inspect the build history:

```bash
docker history hello-captain
```

---

# 🧹 Docker Cleanup

List containers:

```bash
docker ps -a
```

Remove a stopped container:

```bash
docker rm <CONTAINER_ID>
```

Remove the image:

```bash
docker rmi hello-captain
```

Remove unused containers:

```bash
docker container prune
```

Remove unused images:

```bash
docker image prune
```

Be careful with prune commands because they remove unused Docker resources.

---

# ⚠️ Common Errors

## Error 1: Dockerfile Not Found

You may see:

```text
failed to read dockerfile
```

Check:

```bash
ls -la
```

You should see:

```text
Dockerfile
```

Make sure it isn't:

```text
Dockerfile.txt
```

---

# Error 2: Docker Permission Denied

If you see:

```text
permission denied while trying to connect to the Docker daemon
```

Try:

```bash
sudo docker ps
```

For Linux development environments, you can optionally add your user to the Docker group:

```bash
sudo usermod -aG docker $USER
```

Then log out and log back in.

Verify:

```bash
docker ps
```

---

# Error 3: Docker Service Not Running

Check:

```bash
sudo systemctl status docker
```

Start it:

```bash
sudo systemctl start docker
```

Enable it:

```bash
sudo systemctl enable docker
```

---

# Error 4: Wrong Dockerfile Name

Incorrect:

```text
dockerfile
Dockerfile.txt
DockerFile
```

Correct:

```text
Dockerfile
```

---

# Error 5: Wrong Base Image

The project specifically requires:

```dockerfile
FROM alpine:latest
```

Do not replace it with:

```dockerfile
FROM ubuntu
```

or:

```dockerfile
FROM nginx
```

if you want to meet the original project requirements.

---

# 🚀 Advanced Version

The roadmap project suggests extending the application so that a user can provide a name.

Instead of:

```text
Hello, Captain!
```

we want:

```text
Hello, Sravan!
```

For example:

```bash
docker run --rm hello-name Sravan
```

---

# Advanced Dockerfile

Create:

```dockerfile
FROM alpine:latest

ENTRYPOINT ["sh", "-c"]

CMD ["echo Hello, Captain!"]
```

A more flexible version can use an environment variable:

```dockerfile
FROM alpine:latest

CMD ["sh", "-c", "echo Hello, ${NAME:-Captain}!"]
```

Build:

```bash
docker build -t hello-name .
```

Run with the default:

```bash
docker run --rm hello-name
```

Output:

```text
Hello, Captain!
```

Run with a custom name:

```bash
docker run --rm -e NAME=Sravan hello-name
```

Output:

```text
Hello, Sravan!
```

---

# 📚 Dockerfile Instructions to Learn Next

After completing this project, learn:

```text
FROM
RUN
COPY
ADD
WORKDIR
ENV
ARG
EXPOSE
CMD
ENTRYPOINT
USER
VOLUME
HEALTHCHECK
```

Example progression:

```text
Basic Dockerfile
       |
       v
Install packages
       |
       v
Copy application
       |
       v
Set environment variables
       |
       v
Expose application port
       |
       v
CMD / ENTRYPOINT
       |
       v
Multi-stage Dockerfile
       |
       v
Production Docker Image
```

---

# 🏢 Real-World DevOps Use Case

In real DevOps projects, Dockerfiles are used to package applications.

For example:

```text
Developer
    |
    v
Source Code
    |
    v
Dockerfile
    |
    v
docker build
    |
    v
Docker Image
    |
    +------> Docker Registry
    |              |
    |              v
    |          Kubernetes
    |              |
    |              v
    |          Application
    |
    +------> Docker Compose
```

A typical application might use:

```text
Spring Boot
Node.js
Python
Go
Nginx
React
```

and package it into a Docker image.

---

# 🔄 CI/CD Integration

This simple project can later be integrated with GitHub Actions.

Example flow:

```text
Developer
    |
    v
git push
    |
    v
GitHub
    |
    v
GitHub Actions
    |
    +----> Docker Build
    |
    +----> Docker Test
    |
    +----> Docker Image
    |
    v
Container Registry
    |
    v
Server / Kubernetes
```

Example future pipeline:

```text
GitHub Actions
      |
      v
docker build
      |
      v
docker test
      |
      v
docker push
      |
      v
GHCR / Docker Hub
      |
      v
Deployment
```

---

# 🎯 Learning Outcomes

After completing this project, you should understand:

* What Docker is
* What containers are
* What Docker images are
* What a Dockerfile is
* How `FROM` works
* How `CMD` works
* How to build an image
* How to run a container
* Why containers exit
* How to inspect images
* How to view container logs
* Basic Docker troubleshooting

---

# ❓ Interview Questions

### 1. What is Docker?

Docker is a containerization platform used to package and run applications in isolated containers.

### 2. What is a Dockerfile?

A Dockerfile is a text file containing instructions used to build a Docker image.

### 3. What is the purpose of `FROM`?

`FROM` specifies the base image used to build the Docker image.

Example:

```dockerfile
FROM alpine:latest
```

### 4. What is `CMD`?

`CMD` defines the default command executed when a container starts.

Example:

```dockerfile
CMD ["echo", "Hello, Captain!"]
```

### 5. Difference between image and container?

An image is a template.

A container is a running or stopped instance created from an image.

```text
Image
  |
  | docker run
  v
Container
```

### 6. Why does this container exit?

Because:

```bash
echo "Hello, Captain!"
```

finishes execution. Once the container's main process exits, the container stops.

### 7. What does `docker build` do?

It reads the Dockerfile and creates a Docker image.

### 8. What does `docker run` do?

It creates and starts a container from a Docker image.

### 9. What does `--rm` do?

It automatically removes the container after it exits.

### 10. How do you see stopped containers?

```bash
docker ps -a
```

---

# 📋 Final Test

Run these commands:

```bash
cd dockerdockerfilelinuxdevops
```

Check the Dockerfile:

```bash
cat Dockerfile
```

Build:

```bash
docker build -t hello-captain .
```

Run:

```bash
docker run --rm hello-captain
```

Expected:

```text
Hello, Captain!
```

Check the image:

```bash
docker images
```

---

# 📤 GitHub Upload

Initialize Git:

```bash
git init
```

Add files:

```bash
git add Dockerfile README.md
```

Commit:

```bash
git commit -m "Add basic Dockerfile project"
```

Set the main branch:

```bash
git branch -M main
```

Add your repository:

```bash
git remote add origin https://github.com/<YOUR_USERNAME>/dockerdockerfilelinuxdevops.git
```

Push:

```bash
git push -u origin main
```

---

# 🔐 Security Notes

Never commit:

```text
.env
passwords
API keys
AWS credentials
SSH private keys
Docker registry credentials
production secrets
```

For real projects, use:

* Environment variables
* Docker secrets
* GitHub Actions Secrets
* AWS Secrets Manager
* HashiCorp Vault
* Kubernetes Secrets

---

# ✅ Project Checklist

* [ ] Docker installed
* [ ] Docker service running
* [ ] Project directory created
* [ ] `Dockerfile` created
* [ ] `alpine:latest` used
* [ ] `CMD` added
* [ ] Docker image built
* [ ] Container executed
* [ ] `Hello, Captain!` displayed
* [ ] Container logs checked
* [ ] Image inspected
* [ ] Project uploaded to GitHub

---

# 🏷️ GitHub Repository Description

```text
Beginner Docker project demonstrating how to create a basic Docker image using Alpine Linux and run a container that prints Hello, Captain!
```

### GitHub Topics

```text
docker
dockerfile
linux
devops
containers
alpine
docker-beginner
containerization
```

---

# 🏁 Conclusion

This project provides the foundation for learning Docker.

You created a `Dockerfile`, selected an Alpine Linux base image, built a Docker image, created a container, executed a command, verified the output, and learned why the container exits after the command completes.

The next logical progression is:

```text
Basic Dockerfile
       ↓
Dockerfile with RUN/COPY
       ↓
Node.js / Python Docker Application
       ↓
Docker Compose
       ↓
Multi-stage Builds
       ↓
Docker Networking
       ↓
Docker Volumes
       ↓
Docker Registry
       ↓
GitHub Actions CI/CD
       ↓
Kubernetes
       ↓
Production DevOps
```
