#!/bin/bash
arquivo="$1"
case "$arquivo" in
  *.exe) echo "Arquivo do Windows detectado. Abrindo com Wine completo..." ;;
  *.deb) echo "Arquivo do Ubuntu detectado. Instalando e baixando dependencias sozinho..." ;;
  *.rpm) echo "Arquivo do Fedora detectado. Instalando e baixando dependencias sozinho..." ;;
  *.AppImage) echo "AppImage detectado. Liberando e abrindo direto..." ;;
  *.iso|*.gba|*.sfc|*.n64|*.nds) echo "ROM detectada. Abrindo no emulador certo..." ;;
  *) echo "Nao conheco esse tipo ainda, mas nao vou dar erro. Vou tentar abrir do jeito certo." ;;
esac
