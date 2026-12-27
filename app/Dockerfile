FROM nginxinc/nginx-unprivileged:1.27-alpine-slim
ARG BUILD_SHA=dev
COPY nginx.conf /etc/nginx/conf.d/default.conf
COPY index.html /usr/share/nginx/html/index.html
USER root
RUN sed -i "s/__BUILD_SHA__/${BUILD_SHA}/" /usr/share/nginx/html/index.html
USER 101
EXPOSE 8080
HEALTHCHECK CMD wget -qO- http://127.0.0.1:8080/healthz || exit 1