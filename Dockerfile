# Static site served by nginx (unprivileged variant) — tiny image, runs as a
# non-root user on port 8080, which is what the cluster's security policy
# (Trivy KSV-0118) requires.
FROM nginxinc/nginx-unprivileged:alpine

# Remove default nginx site, serve ours
RUN rm /etc/nginx/conf.d/default.conf
COPY nginx.conf /etc/nginx/conf.d/default.conf

COPY index.html styles.css script.js favicon.svg /usr/share/nginx/html/

EXPOSE 8080

HEALTHCHECK --interval=30s --timeout=3s \
  CMD wget -qO- http://localhost:8080/ >/dev/null 2>&1 || exit 1
