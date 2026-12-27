FROM quay.io/fedora/fedora-bootc:latest

# Copia as pecas do NitroOS pra dentro do sistema
COPY nitro-detect.sh /usr/bin/nitro-detect
COPY terminal/nitro-terminal.sh /usr/bin/nitro-terminal
COPY instalador/nitro-instalar.sh /usr/bin/nitro-instalar
COPY modos/nitro-turbo.sh /usr/bin/nitro-turbo
COPY visual/nitro-boot.sh /usr/bin/nitro-boot

RUN chmod +x /usr/bin/nitro-*
