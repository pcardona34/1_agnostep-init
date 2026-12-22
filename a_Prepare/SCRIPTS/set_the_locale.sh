#!/bin/bash

####################################################
### AGNoStep Desktop Wizard
### (c) 2026 Patrick Cardona
###
### Thanks for the GNUstep Developers Community.
### This is Free and Open Source software.
### Read License in the root directory.
####################################################

################################
### Set the Locale and TZ
################################

function set_the_locale
{
sudo -v
if [ $? -ne 0 ];then
	alert "You are not allowed to execute ${0}."
	exit 1
fi

clear
# Setting the Timezone
sudo dpkg-reconfigure tzdata
# Setting the Locale
sudo dpkg-reconfigure locales
# Setting the Keyboard
sudo dpkg-reconfigure keyboard-configuration

clear

ok "All was done"
sleep 1
}

