#
#	This file is part of the OrangeFox Recovery Project
# 	Copyright (C) 2024-2025 The OrangeFox Recovery Project
#
#	OrangeFox is free software: you can redistribute it and/or modify
#	it under the terms of the GNU General Public License as published by
#	the Free Software Foundation, either version 3 of the License, or
#	any later version.
#
#	OrangeFox is distributed in the hope that it will be useful,
#	but WITHOUT ANY WARRANTY; without even the implied warranty of
#	MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
#	GNU General Public License for more details.
#
# 	This software is released under GPL version 3 or any later version.
#	See <http://www.gnu.org/licenses/>.
#
# 	Please maintain this if you use this script or any part of it
#
FDEVICE="a22x"

fox_get_target_device() {
	local chkdev=$(echo "$BASH_SOURCE" | grep -w "$FDEVICE")
	if [ -n "$chkdev" ]; then
		FOX_BUILD_DEVICE="$FDEVICE"
	else
		chkdev=$(set | grep BASH_ARGV | grep -w "$FDEVICE")
		[ -n "$chkdev" ] && FOX_BUILD_DEVICE="$FDEVICE"
	fi
}

if [ -z "$1" -a -z "$FOX_BUILD_DEVICE" ]; then
	fox_get_target_device
fi

if [ "$1" = "$FDEVICE" -o "$FOX_BUILD_DEVICE" = "$FDEVICE" ]; then
	# Initial exports
	export ALLOW_MISSING_DEPENDENCIES=true
	export FOX_ALLOW_EARLY_SETTINGS_LOAD=1
	export LC_ALL="C"

	# Maintainer / version
	export OF_MAINTAINER="rufnxprjkt"
	export FOX_BUILD_TYPE="unofficial"
	export FOX_VANILLA_BUILD=1
    export FOX_VARIANT="A12+_OneUI"
    export FOX_MAINTAINER_PATCH_VERSION=$(date +"%Y%m%d")

	# Device info
	export OF_DYNAMIC_FULL_SIZE=7239368704
	export FOX_DYNAMIC_SAMSUNG_FIX=1
	export OF_ENABLE_LPTOOLS=1

	# Prebuilt - Kernel
	export OF_FORCE_PREBUILT_KERNEL=1

	# FBE
	export OF_SKIP_FBE_DECRYPTION=1

	# Display
    export OF_STATUS_H=65
	export OF_SCREEN_H=2400
	export OF_STATUS_INDENT_LEFT=55
	export OF_STATUS_INDENT_RIGHT=55
	export OF_HIDE_NOTCH=1
	export OF_USE_GREEN_LED=0

	# AVB
	export OF_PATCH_AVB20=1
	export OF_USE_MAGISKBOOT=1
	export OF_USE_MAGISKBOOT_FOR_ALL_PATCHES=1

	# Misc behavior
	export FOX_DELETE_AROMAFM=1
    export OF_LOOP_DEVICE_ERRORS_TO_LOG=1
	export FOX_RESET_SETTINGS=1
	export OF_NO_SPLASH_CHANGE=1
	export FOX_NO_SAMSUNG_SPECIAL=1
	export OF_QUICK_BACKUP_LIST="/boot;/data;"
	export FOX_MISCELLANEOUS_ROOT_DIRECTORY=/external_sd

	# Extra tools
	export FOX_USE_BASH_SHELL=1
	export FOX_ASH_IS_BASH=1
	export FOX_USE_NANO_EDITOR=1
	export FOX_USE_TAR_BINARY=1
	export FOX_USE_SED_BINARY=1
	export FOX_USE_GREP_BINARY=1
	export FOX_USE_XZ_UTILS=1

	# Log build vars
	if [ -n "$FOX_BUILD_LOG_FILE" -a -f "$FOX_BUILD_LOG_FILE" ]; then
		export | grep "FOX" >> $FOX_BUILD_LOG_FILE
		export | grep "OF_" >> $FOX_BUILD_LOG_FILE
		export | grep "TW_" >> $FOX_BUILD_LOG_FILE
		export | grep "TARGET_" >> $FOX_BUILD_LOG_FILE
	fi
fi
