#!/bin/bash

# Exit if any command fails
set -e



if [ -f /etc/os-release ] && ( . /etc/os-release && [[ "$ID" == "fedora" || "$ID_LIKE" == *"fedora"* ]] ); then
    echo "Fedora based!"
    sudo dnf install -y hplip hplip-gui
else
	if [ -f /etc/os-release ]; then
    . /etc/os-release
    if [ "$ID" = "ubuntu" ] || [[ "$ID_LIKE" == *"ubuntu"* ]]; then
        echo "This is Ubuntu or an Ubuntu-based distro."
        sudo apt install -y hplip hplip-gui
    else
        echo "This is another distro.Exiting...!"
         exit 0
    fi
fi

fi


# run Setup
echo "Install drivers. When downloading, be patient and wait until it responds!!!!!"
echo ""

hp-setup

echo "Done."
echo "There will be 2 printers. 1st printer is used once power on.After some point it switches to 2nd printer. Make 2nd printer a default one."
echo "Also: don't forget to install plugins to both printers!!"