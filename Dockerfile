FROM nginx:1.27-alpine
COPY deploy/nginx.conf /etc/nginx/conf.d/default.conf
COPY index.html build-bom.html red-bricks.html how-it-works.html favicon.svg /usr/share/nginx/html/
EXPOSE 80
