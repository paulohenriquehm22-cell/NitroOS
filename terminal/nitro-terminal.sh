#!/bin/bash
clear
echo "        N"
echo "     NITRO OS"
echo "Terminal universal - pode usar comando de Ubuntu, Arch ou Fedora"
echo "Digite sair para fechar"
echo ""
while true; do
  read -p "nitro@os:~$ " cmd
  [ "$cmd" = "sair" ] && break
  case "$cmd" in
    "sudo apt install "*|"sudo pacman -S "*|"sudo dnf install "*)
      echo "Entendi! No NitroOS eu instalaria isso sozinho, sem erro de dependencia."
      ;;
    *)
      eval "$cmd"
      ;;
  esac
done
