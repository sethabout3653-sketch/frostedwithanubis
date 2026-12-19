# Stage 1: Grab the official Anubis binary
FROM ghcr.io/techarohq/anubis:latest AS anubis

# Stage 2: Lightweight static web server
FROM nginx:alpine

# Copy the Anubis binary into the container
COPY --from=anubis /ko-app/anubis /usr/local/bin/anubis

# Copy your HTML files and Nginx config
COPY index.html /usr/share/nginx/html/index.html
COPY nginx.conf /etc/nginx/nginx.conf

# Configure Anubis to listen on 8080 and forward to Nginx on 3000
ENV BIND=":8080"
ENV TARGET="http://127.0.0.1:3000"
ENV DIFFICULTY="4"
ENV COOKIE_SECURE="true"
ENV USE_REMOTE_ADDRESS="true"

EXPOSE 8080

# Start Nginx in the background, then start Anubis in the foreground
CMD ["sh", "-c", "nginx && exec /usr/local/bin/anubis"]
