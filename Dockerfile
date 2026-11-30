# syntax=docker/dockerfile:1
FROM public.ecr.aws/lambda/provided:al2023
RUN --mount=type=cache,target=/var/cache/dnf,sharing=locked \
    dnf -y --setopt=keepcache=1 update
ARG TARGETPLATFORM
COPY $TARGETPLATFORM/lambda-promtail /usr/bin/
ENTRYPOINT [ "/usr/bin/lambda-promtail" ]