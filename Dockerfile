
# Download the lightweight Linux Nginx base image
FROM nginx:alpine

# Copy our website into the default Nginx web directory
COPY index.html /usr/share/nginx/html/index.html

# Document that the website uses port 80 inside the container
EXPOSE 80
