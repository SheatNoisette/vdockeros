from alpine:latest

RUN apk update
RUN apk add gcc gc bash git make musl-dev gc-static libx11-dev

RUN git clone https://github.com/vlang/v.git /tmp/v/

WORKDIR /tmp/v/
RUN make && ./v symlink

WORKDIR /programs/
CMD ["sh", "./make_world.sh"]
