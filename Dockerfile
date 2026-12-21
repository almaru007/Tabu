FROM nginx:alpine
COPY index.html mime-mascot.png /usr/share/nginx/html/
CMD ["sh", "-c", "sed -i \"s/80;/${PORT:-80};/g\" /etc/nginx/conf.d/default.conf && nginx -g 'daemon off;'"]
