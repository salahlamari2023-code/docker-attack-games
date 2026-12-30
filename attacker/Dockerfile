FROM alpine:3.21
RUN apk add --no-cache openssh curl
ARG PLAYER_PASSWORD
RUN adduser -D -s /bin/sh player && echo "player:${PLAYER_PASSWORD}" | chpasswd
RUN ssh-keygen -A
RUN sed -i 's/^#\?PermitRootLogin.*/PermitRootLogin no/' /etc/ssh/sshd_config && \
    sed -i 's/^#\?PasswordAuthentication.*/PasswordAuthentication yes/' /etc/ssh/sshd_config
EXPOSE 22
CMD ["/usr/sbin/sshd", "-D", "-e"]