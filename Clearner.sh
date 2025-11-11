#!/bin/bash

# ==========================================
# 🚀 Docker Cleaner Script
# Made by SATYAM
# ==========================================

# Colors
RED="\e[31m"
GREEN="\e[32m"
YELLOW="\e[33m"
CYAN="\e[36m"
RESET="\e[0m"

# Animated typing function
animate() {
  text=$1
  for ((i=0; i<${#text}; i++)); do
    echo -ne "${text:$i:1}"
    sleep 0.02
  done
  echo ""
}

# Progress bar animation
progress_bar() {
  total=30
  for ((i=0; i<=total; i++)); do
    percent=$(( i * 100 / total ))
    bar=$(printf "%-${total}s" "#" | cut -c1-$i)
    echo -ne "\r${CYAN}[${bar// /#}${RESET}${CYAN}$(printf '%*s' $((total - i)) '')] ${percent}%%${RESET}"
    sleep 0.05
  done
  echo -e "\n${GREEN}✔ Completed!${RESET}"
}

# Menu loop
clear
echo -e "${CYAN}=============================="
echo -e "     Docker Cleaner Tool"
echo -e "        Made by SATYAM"
echo -e "==============================${RESET}"

while true; do
  echo ""
  echo -e "${YELLOW}1) Delete ALL Docker containers & data (Purge everything)"
  echo -e "2) Exit${RESET}"
  echo ""
  read -p "Choose an option [1-2]: " choice

  case $choice in
    1)
      animate "${RED}⚠ WARNING: This will delete ALL Docker containers, images, volumes, and networks!${RESET}"
      read -p "Are you sure? (y/n): " confirm
      if [[ $confirm == "y" || $confirm == "Y" ]]; then
        echo ""
        animate "${CYAN}Stopping all containers...${RESET}"
        docker stop $(docker ps -aq) &>/dev/null
        progress_bar

        animate "${CYAN}Deleting all containers...${RESET}"
        docker rm -f $(docker ps -aq) &>/dev/null
        progress_bar

        animate "${CYAN}Removing all images, networks, and volumes...${RESET}"
        docker system prune -a --volumes -f &>/dev/null
        progress_bar

        animate "${GREEN}✅ All Docker data successfully purged.${RESET}"
      else
        animate "${YELLOW}Operation cancelled.${RESET}"
      fi
      ;;
    2)
      animate "${GREEN}👋 Exiting... Goodbye!${RESET}"
      exit 0
      ;;
    *)
      animate "${RED}Invalid option. Please choose 1 or 2.${RESET}"
      ;;
  esac
done
