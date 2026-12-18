
FROM nginx:alpine

LABEL maintainer="HorizonTechX DevOps Intern"

COPY index.html /usr/share/nginx/html/index.html

EXPOSE 80

# Check whether the Nginx web server is responding
HEALTHCHECK --interval=30s --timeout=3s --start-period=5s --retries=3 \
  CMD wget -q -O /dev/null http://127.0.0.1/ || exit 1

CMD ["nginx", "-g", "daemon off;"]
