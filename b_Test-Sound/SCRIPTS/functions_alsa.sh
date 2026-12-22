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
### Setting Alsa
################################

#####################################
SOUND=RESOURCES/Simple_music_box_rythm.wav
### RPI CONFIG
RPI_CONFIG=/boot/firmware/config.txt

function test_sound
{

STR="Testing Sound"
titulo

aplay $SOUND

if dialog --title "Sound test" \
 --yesno "
 Did you ear the sound?" 12 50
then	
	ok "Sound config is ok"
else
	alert "Sound badly set."
	is_hw_rpi
	if [ $RPI -eq 0 ];then
		MOD=$(echo $MODEL | awk '{print $3}')
		case "$MOD" in
		"400"|"500")
			grep -e "dtoverlay=vc4-kms-v3d,noaudio" $RPI_CONFIG
			if [ $? -eq 0 ];then
				info "$RPI_CONFIG has been set."
				cat /proc/asound/cards | grep -e "0 \[UC02"
				if [ $? -eq 0 ];then
					info "USB2JACK is the default sound card."
					alert "You must init, then set sound level with alsamixer \
					command and finaly store it..."
					cli "sudo alsactl init\n\talsamixer\n\tsudo  \
					alsactl store\n\tsudo reboot"
					exit 1
				fi

			else
				alert "You must set $RPI_CONFIG with the noaudio flag and reboot."
				exit 1
			fi;;
		*) warning "Read documentation about your sound device.";;
		esac
	else
		if is_hw_apple;then
			info "Run stage 'c_Optional-MacSet' to set your hardware. Then get back here."
			exit 1
		fi
	fi
fi
}
