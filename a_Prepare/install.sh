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
### Prepare Agnostep Context
################################

################################
### VARS
SPIN='/-\|'
FIND="YES"
SCRIPTS=../../../SCRIPTS

if [ ! -d ${SCRIPTS} ];then
    echo -e "Bad path: main SCRIPTS folder was not found.\n"
    exit 1
fi

################################
### You must be superuser to install
sudo -v

clear
### Console
#######################
sudo dpkg-reconfigure console-setup

### Getting infos...
# Timezone
if [ -f /etc/timezone ];then
	TZ=$(cat /etc/timezone)
else
	ZONE=$(ls -l /etc/localtime | awk '{print $11}' | awk -F/ '{print $5}')
	COUNTRY=$(ls -l /etc/localtime | awk '{print $11}' | awk -F/ '{print $6}')
	TZ="$ZONE/$COUNTRY"
fi
KB=$(tail -n 6 /etc/vconsole.conf | head -n 3)

if dialog --no-shadow --backtitle "Localization" \
 --title "Locale and Timezone" \
 --yesno "
Your system is set with:
Timezone: $TZ
Lang: ${LANG}
$KB

Do you want to change these settings? " 15 50;then

	if [ -f SCRIPTS/set_the_locale.sh ] && [ -r SCRIPTS/set_the_locale.sh ];then
		. SCRIPTS/set_the_locale.sh
		set_the_locale 
	else
		alert "The script 'set_the_locale.sh' was not found."
		exit 1
	fi
	printf "Stage a: "; green "all was done."; printf "\n"
	MSG="Seconds before logout: "
	warning "You should log out and back in again to apply the \
	locale changes.\nThen, come back here and run again:"
    cli "bash ./agnowiz.sh"

	DELAY=6
	timer
	if [ -f SCRIPTS/lo.sh ] && [ -r SCRIPTS/lo.sh ];then
		. SCRIPTS/lo.sh
		exit
	else
		warning "Log out failed. You should do it by yourself."
	fi
printf "Stage a: "; green "all was done."; printf "\n"
fi

### Syncing libs
sudo ldconfig

APPLE=1 # We assume not an Apple computer by default
if is_hw_apple;then
    warning "You might run 'c_Optional_IntelMacBookSet' stage."
    sleep 6
else
    info "The System is up to date.\nYou may go on: install GNUstep libs now."
    sleep 3
fi


