#!/bin/bash

# Colors
red="\e[91m"
green="\e[92m"
yellow="\e[93m"
blue="\e[94m"
cyan="\e[96m"
reset="\e[0m"

# Clear screen and show banner
clear
echo -e "${yellow}"
echo "╔═══════════════════════════════════════════════════════╗"
echo "║                                                       ║"
echo "║   ${cyan}███████╗ █████╗ ████████╗${yellow}     DEV TOOL BY SATYAM   ║"
echo "║   ${cyan}██╔════╝██╔══██╗╚══██╔══╝${yellow}                       ║"
echo "║   ${cyan}███████╗███████║   ██║${yellow}                          ║"
echo "║   ${cyan}╚════██║██╔══██║   ██║${yellow}                          ║"
echo "║   ${cyan}███████║██║  ██║   ██║${yellow}                          ║"
echo "║                                                       ║"
echo "╚═══════════════════════════════════════════════════════╝"
echo -e "${reset}"
sleep 1

# Menu loop
while true; do
  echo -e "\n${yellow}Select an option:${reset}"
  echo -e "${blue}1️⃣${reset} Install OpenSSH Server"
  echo -e "${blue}2️⃣${reset} Install Tmate"
  echo -e "${blue}3️⃣${reset} Install SSHx"
  echo -e "${blue}4️⃣${reset} Exit"
  echo -ne "\n${cyan}Enter your choice ➤ ${reset}"
  read choice

  case $choice in
    1)
      echo -e "${yellow}⚙️ Installing OpenSSH Server...${reset}"
      sudo apt update -y >/dev/null 2>&1
      sudo apt install -y openssh-server >/dev/null 2>&1
      sudo systemctl enable ssh >/dev/null 2>&1
      sudo systemctl start ssh >/dev/null 2>&1
      echo -e "${green}✅ OpenSSH installed successfully!${reset}\n"
      IP=$(hostname -I | awk '{print $1}')
      PORT=$(grep "^Port" /etc/ssh/sshd_config | awk '{print $2}')
      [ -z "$PORT" ] && PORT=22
      echo -e "🔗 Connect using: ${cyan}ssh root@${IP} -p ${PORT}${reset}\n"
      ;;
    2)
      echo -e "${yellow}⚙️ Installing Tmate (Instant SSH)...${reset}"
      sudo apt update -y >/dev/null 2>&1
      sudo apt install -y tmate >/dev/null 2>&1
      echo -e "${green}✅ Tmate installed successfully!${reset}"
      echo -e "🚀 Generating session link..."
      TMATE=$(tmate -F | grep 'ssh session' | head -n 1)
      echo -e "🔗 ${cyan}${TMATE}${reset}\n"
      ;;
    3)
      echo -e "${yellow}⚙️ Installing SSHx (Web SSH Access)...${reset}"
      curl -sSf https://sshx.io/get | sh >/dev/null 2>&1
      echo -e "${green}✅ SSHx installed successfully!${reset}"
      echo -e "🌐 To start session: ${cyan}sshx${reset}\n"
      ;;
    4)
      echo -e "${red}👋 Exiting SatDev Tool. Goodbye!${reset}\n"
      exit 0
      ;;
    *)
      echo -e "${red}❌ Invalid choice! Please try again.${reset}"
      ;;
  esac

  echo -e "${yellow}──────────────────────────────────────────────${reset}"
done
