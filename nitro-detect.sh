#!/bin/bash
clear
echo "        N"
echo "     NITRO OS"
echo "Reconhecendo seu PC sozinho..."
echo ""
echo "Processador: $(grep -m1 'model name' /proc/cpuinfo | cut -d: -f2 | xargs)"
echo "Memoria RAM: $(free -h | awk '/Mem:/ {print $2}')"
echo "Placa de video: $(lspci | grep -i -E 'vga|3d' | cut -d: -f3- | xargs)"
if command -v nvidia-smi >/dev/null; then
  echo "Driver Nvidia: $(nvidia-smi --query-gpu=driver_version --format=csv,noheader)"
fi
if command -v vulkaninfo >/dev/null; then
  echo "Vulkan: SIM, detectado"
else
  echo "Vulkan: nao encontrado, NitroOS usaria OpenGL sem erro"
fi
echo ""
echo "Pronto. Voce nao precisou configurar nada."
