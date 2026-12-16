# Same setup as fishcareai.com on anysites: its build worker cannot reach
# Docker Hub, so pull the official image from the ECR Public mirror, and
# listen on 3000.
FROM public.ecr.aws/docker/library/nginx:alpine
COPY nginx.conf /etc/nginx/conf.d/default.conf
COPY public /usr/share/nginx/html
EXPOSE 3000
CMD ["nginx", "-g", "daemon off;"]
