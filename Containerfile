FROM fedora:latest
RUN dnf update
RUN dnf install pip \
    && dnf install tuxpaint \
    && dnf install vim \
    && dnf install httpd
COPY myinfo.html /var/www/html/myinfo.html
EXPOSE 80
CMD httpd -D FOREGROUND