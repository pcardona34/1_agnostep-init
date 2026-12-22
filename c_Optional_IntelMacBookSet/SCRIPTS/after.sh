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
### Set  an  Intel  MacBook (2/2)
################################

function after_reboot
{
# Ensure ALSA modules active (if needed)
sudo modprobe snd_hda_intel || true

# Test for Master control and set initial volume
if amixer scontrols | grep -q "Master"; then
  amixer set Master 80%
  sudo alsactl store
else
  echo "Master not found; ensure /etc/asound.conf softvol configured and rebooted."
fi

### Setting TLP
sudo systemctl enable --now tlp

ok "Post-reboot setup done."
}
