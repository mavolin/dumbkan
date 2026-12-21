FROM alpine
ARG TARGETPLATFORM

RUN apk add --no-cache libstdc++

COPY $TARGETPLATFORM/dumbkan /dumbkan

ENTRYPOINT ["/dumbkan"]