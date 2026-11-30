FROM public.ecr.aws/lambda/provided:al2023.2026.11.24.13
RUN dnf -y update && \
    dnf clean all
ARG TARGETPLATFORM
COPY $TARGETPLATFORM/lambda-promtail /usr/bin/
ENTRYPOINT [ "/usr/bin/lambda-promtail" ]