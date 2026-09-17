https://roadmap.sh/projects/basic-dockerfile


# Basic Dockerfile

Beginner Docker project to create a simple Docker image using `alpine:latest`.

When the container runs, it prints:

```text
Hello, Captain!
```

## 🎯 Objective

Learn the basics of:

* Dockerfile
* Docker image
* Docker container
* `FROM`
* `CMD`
* Building and running Docker images

## 📁 Project Structure

```text
dockerdockerfilelinuxdevops/
├── Dockerfile
└── README.md
```

## 🐳 Dockerfile

Create a file named `Dockerfile` in the root directory:

```dockerfile
FROM alpine:latest

CMD ["echo", "Hello, Captain!"]
```

## 🔨 Build Image

Run:

```bash
docker build -t hello-captain .
```

Verify:

```bash
docker images
```

## ▶️ Run Container

```bash
docker run --rm hello-captain
```

Expected output:

```text
Hello, Captain!
```

## 🔍 Verify Container

```bash
docker ps -a
```

The `--rm` option automatically removes the container after it exits.

## 🧠 Dockerfile Explanation

### `FROM`

```dockerfile
FROM alpine:latest
```

Uses Alpine Linux as the base image.

### `CMD`

```dockerfile
CMD ["echo", "Hello, Captain!"]
```

Runs the `echo` command when the container starts.

## 🚀 Advanced Version

As a next step, modify the image to accept a name and print:

```text
Hello, Sravan!
```

Example:

```bash
docker run --rm hello-name Sravan
```

## 📚 What I Learned

* Creating a Dockerfile
* Using an Alpine base image
* Building Docker images
* Running Docker containers
* Understanding `FROM` and `CMD`

## 📌 GitHub Description

```text
Beginner Docker project demonstrating how to create and run a basic Docker image using Alpine Linux.
```

## 🏷️ GitHub Topics

```text
docker
dockerfile
linux
devops
containers
alpine
docker-beginner
```
