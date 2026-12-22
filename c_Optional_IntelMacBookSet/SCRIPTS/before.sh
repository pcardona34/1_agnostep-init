#!/bin/bash

####################################################
### AGNoStep Desktop Wizard
### (c) 2026 Patrick Cardona
###
### Thanks for the GNUstep Developers Community
### This is Free and Open Source software.
### Read License in the root directory.
####################################################

################################
### Set  an  Intel  MacBook (1/2)
################################

function before_reboot
{
pushd . >/dev/null
cd MACSET || exit 1

# Keyboard
printf "Keyboard...\n"
sudo cp --verbose ./keyboard /etc/default/
sudo DEBIAN_FRONTEND=noninteractive dpkg-reconfigure keyboard-configuration
sudo udevadm trigger --subsystem-match=input --action=change

# Trackpad
printf "Trackpad...\n"
sudo cp --verbose ./40-libinput.conf /etc/X11/xorg.conf.d/

# Sound basics (install ALSA utils and copy asound.conf)
printf "Sound basic...\n"
if [ ! -f /etc/modeprobe.d/alsa-base ];then
    sudo touch /etc/modprobe.d/alsa-base
    echo "options snd-hda-intel model=mbp61" | sudo tee -a /etc/modprobe.d/alsa-base
    echo "You must reboot to apply the changes."
else
    printf "Alsa modprobe: already set.\n"
fi
sudo cp ./asound.conf /etc/

popd >/dev/null || exit 1

ok "Done"
warning "Reboot now to reload kernel modules and apply changes. Then run again this module and answer yes to the question."
}
