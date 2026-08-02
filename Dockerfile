FROM nginx:alpine

LABEL org.opencontainers.image.title="developer-workspace-web"
LABEL org.opencontainers.image.description="Docker workstation mission web server"

COPY site/ /usr/share/nginx/html/

EXPOSE 80

HEALTHCHECK --interval=30s --timeout=3s --start-period=5s --retries=3 \
  CMD wget -qO- http://localhost/ > /dev/null || exit 1
