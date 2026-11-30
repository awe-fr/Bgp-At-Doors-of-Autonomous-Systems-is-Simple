FROM alpine:3.24.4

# install frr package
RUN apk update && apk add --no-cache frr frr-pythontools iproute2

# copy config file
COPY daemons /etc/frr/daemons
COPY frr.conf /etc/frr/frr.conf
COPY start.sh /start.sh

# give permission
RUN chmod +x /start.sh
RUN chown -R frr:frr /etc/frr && chmod 640 /etc/frr/*.conf

ENTRYPOINT ["/start.sh"]
