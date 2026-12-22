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
### Auto logout
################################

if [ -n "$DISPLAY" ];then
	echo "Graphic session..."
	warning "Log out failed. You should do it by yourself."
else
	sudo pkill login
fi
