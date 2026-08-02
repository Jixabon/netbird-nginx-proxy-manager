FROM jlesage/nginx-proxy-manager:latest

# install netbird client
RUN apk add --no-cache curl && \
    curl -fsSL https://pkgs.netbird.io/install.sh | sh

# register netbird as an s6 service so it runs alongside nginx
COPY netbird-service /etc/services.d/netbird
RUN chmod +x /etc/services.d/netbird/run
