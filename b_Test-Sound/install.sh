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
### Test the sound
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

if [ -f SCRIPTS/functions_alsa.sh ] && [ -r SCRIPTS/functions_alsa.sh ];then
	. SCRIPTS/functions_alsa.sh
fi

################################
### You must be superuser to install
sudo -v

clear
### Sound
test_sound

