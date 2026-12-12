# HorizonTechX Docker Web Server

## Project Description
This project demonstrates how to deploy a web server using Docker.

## Technologies Used
- Docker
- HTML
- Nginx

## How to Run

1. Build Docker Image:
   ```bash
   docker build -t horizontechx-webserver:v1 .
   ```

2. Run Docker Container:
   ```bash
   docker run -d -p 8080:80 --name horizontechx-container horizontechx-webserver:v1
   ```

3. Open Browser:

   http://localhost:8080

## Status
Page is working successfully.