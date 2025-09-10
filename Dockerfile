FROM alpine:3.22.0 AS build

ARG ARCH
ENV ARCH=$ARCH
ARG TAG
ENV TAG=$TAG

RUN apk add wget bash gcc musl-dev linux-headers make meson git util-linux-dev upx
ADD build.sh /build/build.sh
RUN /build/build.sh


FROM scratch AS export
COPY --from=build /nvme-cli.tar.gz .
