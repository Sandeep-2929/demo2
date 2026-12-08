FROM nginx:alpine

# Remove default nginx index page and copy our static site
RUN rm -rf /usr/share/nginx/html/*
COPY index.html /usr/share/nginx/html/index.html

# Configure Nginx to listen on port 4000 instead of default port 80
RUN printf 'server {\n\
    listen 4000;\n\
    listen [::]:4000;\n\
    server_name localhost;\n\
\n\
    location / {\n\
        root /usr/share/nginx/html;\n\
        index index.html;\n\
        try_files $uri $uri/ /index.html;\n\
    }\n\
\n\
    error_page 500 502 503 504 /50x.html;\n\
    location = /50x.html {\n\
        root /usr/share/nginx/html;\n\
    }\n\
}\n' > /etc/nginx/conf.d/default.conf

EXPOSE 4000


CMD ["nginx", "-g", "daemon off;"]
