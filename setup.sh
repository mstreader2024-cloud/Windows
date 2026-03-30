#!/bin/bash

clear
echo "Windows Installer"

echo "1) Windows 2019"
echo "2) Windows 2022"
read -p "Select: " os

if [ "$os" == "1" ]; then
    OS="Windows_Server_2019"
else
    OS="Windows_Server_2022"
fi

PASS="Maddy123@@@"

echo "Installing $OS..."
echo "Username: Administrator"
echo "Password: $PASS"

wget https://raw.githubusercontent.com/leitbogioro/Tools/master/Linux_reinstall/InstallNET.sh -O reinstall.sh

bash reinstall.sh -dd "$OS" --pwd "$PASS"
