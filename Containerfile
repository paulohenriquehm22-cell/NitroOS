FROM quay.io/fedora/fedora-bootc:latest

# Tela do NitroOS (leve, barra embaixo)
RUN dnf install -y plasma-desktop sddm konsole dolphin && dnf clean all
RUN systemctl enable sddm

# Copia as pecas do NitroOS pra dentro do sistema
COPY nitro-detect.sh /usr/bin/nitro-detect
COPY terminal/nitro-terminal.sh /usr/bin/nitro-terminal
COPY instalador/nitro-instalar.sh /usr/bin/nitro-instalar
COPY modos/nitro-turbo.sh /usr/bin/nitro-turbo
COPY visual/nitro-boot.sh /usr/bin/nitro-boot

RUN chmod +x /usr/bin/nitro-*

# Identidade NitroOS
RUN printf 'NAME="NitroOS"\nPRETTY_NAME="NitroOS"\nID=nitroos\nVERSION_ID="1"\nHOME_URL="https://github.com/paulohenriquehm22-cell/NitroOS"\n' > /usr/lib/os-release
RUN echo "nitroos" > /etc/hostname

# Esconder outros nomes
RUN dnf remove -y fedora-logos fedora-release-notes 2>/dev/null; true
RUN printf 'GRUB_DISTRIBUTOR="NitroOS"\n' >> /etc/default/grub
