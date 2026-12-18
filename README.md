
# HorizonTechX - Web Server using Docker

## Project Overview
This project demonstrates how to build, deploy, run, and manage an Nginx web server using Docker containerization.

## Technologies Used
- Docker
- Dockerfile
- Nginx (Alpine)
- HTML
- CSS

## Project Structure
```text
HorizonTechX_DockerWebServer/
├── Dockerfile
├── index.html
└── README.md
```

## Docker Image Build

Build the Docker image:

```bash
docker build -t horizontechx-webserver:v2 .
```

Verify the image:

```bash
docker images
```

## Deploy Web Server

Run the container:

```bash
docker run -d --name horizontechx-v2 -p 8083:80 horizontechx-webserver:v2
```

Open the application:

http://localhost:8083

## Container Lifecycle Management

Check running containers:

```bash
docker ps
```

Stop the container:

```bash
docker stop horizontechx-v2
```

Start the container:

```bash
docker start horizontechx-v2
```

Restart the container:

```bash
docker restart horizontechx-v2
```

View container logs:

```bash
docker logs horizontechx-v2
```

Inspect container details:

```bash
docker inspect horizontechx-v2
```

## Container Health Monitoring

The Dockerfile includes a HEALTHCHECK instruction to monitor the Nginx web server.

```dockerfile
HEALTHCHECK --interval=30s --timeout=3s --start-period=5s --retries=3 \
  CMD wget -q -O /dev/null http://127.0.0.1/ || exit 1
```

Check container health:

```bash
docker inspect --format='{{.State.Health.Status}}' horizontechx-v2
```

Expected result:

```text
healthy
```

## Troubleshooting

Check container logs:

```bash
docker logs horizontechx-v2
```

Check container status:

```bash
docker ps -a
```

Check port mapping:

```bash
docker port horizontechx-v2
```

If the container is stopped, start it again:

```bash
docker start horizontechx-v2
```

## Docker Best Practices
- Use lightweight base images such as nginx:alpine.
- Use meaningful image and container names.
- Monitor container health using HEALTHCHECK.
- Expose only required application ports.
- Review container logs to troubleshoot issues.
- Keep application files and Docker configuration organized.

## Learning Outcomes
- Learned Docker containerization fundamentals.
- Built and deployed an Nginx web server.
- Practiced Docker container lifecycle commands.
- Configured and monitored container health.
- Learned basic troubleshooting and deployment practices.

## Project Status
Successfully deployed and tested the Docker-based Nginx web server.

**Organization:** HorizonTechX  
**Project:** Web Server using Docker  
**Status:** Completed
