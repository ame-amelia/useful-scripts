#!/bin/sh

# this script uninstall all 3rd party apps installed on an android device.
# it's main purpose is to remove all unnecessary apps which come preinstalled with some devices, i.e., Booking.com, TikTok, Facebook...
# so i'd only use this script on devices which are new or have just been reset to its factory state.

echo "Removing pre-installed apps. Make sure your device is plugged in (and that it is the only device which can interface with adb.)"

#check for adb existence
if [ ! adb ]; then
    echo "ADB not found in \$PATH. Checking working directory..."
    if [ ! ./adb ]; then
        echo "The ADB executable is not found. You might want to install it first, or enter the platform-tools directory."
        exit 1
    fi
    cmd_prefix="./"
fi
cmd_prefix=""

#confirm deletion with user
getopts "y" noconfirm
if [ $noconfirm = "?" ]; then
    echo -e "Are you *really* sure you want to do this? This script will NOT ask for confirmation when deleting each package. (y/N)"
    echo "Also, avoid this message by passing -y to this script."
    read confirmation
    if [ -z $confirmation ] || [ $confirmation != "y" ]; then
        echo "Exiting."
        exit 1
    fi
fi

#delete packages
package_list=$(eval $cmd_prefix"adb shell pm list packages -3" | awk -F ":" '{ printf "%s ", $2 }')

for package in $package_list; do
    echo "Uninstalling $package."
    adb shell pm uninstall $package
done

echo "nothing left to do. exiting."
