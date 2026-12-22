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
### Setting an Intel MacBook
################################

################################
### VARS
SCRIPTS=../../../SCRIPTS


if [ ! -d ${SCRIPTS} ];then
    echo -e "Bad path: main SCRIPTS folder was not found.\n"
    exit 1
fi

if ! is_hw_apple;then
	alert "Do not try on other computer. Read README in the module folder."
	exit 1
fi

for FUNC in before after
do
	if [ -f "SCRIPTS/${FUNC}.sh" ] && [ -r "SCRIPTS/${FUNC}.sh" ];then
		  # shellcheck source=/dev/null
		. "SCRIPTS/${FUNC}.sh"
	else
		alert "SCRIPT ${FUNC} Not found!"
		exit 1
	fi
done

################################
### You must be superuser to install
sudo -v

clear

if dialog --title "Intel MacBook Set" --yesno \
	"Did you already set and reboot the MacBook once?" 12 60;then
	after_boot
else
	before_reboot
	warning "You must REBOOT..."
fi
