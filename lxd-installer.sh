#! /bin/bash
# Programming and idea by : Iman Homayouni
# GitLab : http://gitlab.homayouni.info/
# Email : iman@homayouni.info
# Last update : Sun, 02 Nov 2025 15:28:29
# lxd-installer v1.0.0 [main branch]
# ------------------------------------------------------------------------------------------------------------------ #

# main repo
repo='http://storage.homayouni.info/snap-images'

# checking directory
[ "$(pwd)" != "/opt/lxd-installer" ] && echo -e "[!] You are not in /opt/lxd-installer" && exit 1

# change dir to temp
cd /tmp/

# download check-root-privilege project
git -c http.sslVerify=false clone https://gitlab.homayouni.info/homayouni/check-root-privilege -b main

# run check-root-privilege script
bash check-root-privilege/check-root-privilege.sh &> /dev/null
[ "$?" != "0" ] && echo 'Permission denied. use root user' && exit 1

# download find-os-version project
git -c http.sslVerify=false clone https://gitlab.homayouni.info/homayouni/find-os-version -b main

# run find-os-version script
bash find-os-version/find-os-version.sh | grep -i 'focal\|jammy\|noble' &> /dev/null
[ "$?" != "0" ] && echo 'Only focal|jammy|noble distribution [Linux Ubuntu 20.04|22.04|24.04] supported' && exit 1

# back to orig dir
cd /opt/lxd-installer/

# create header
echo -e "[>] We want to install following version :"
echo -e "-------------------------------------------------------------"
cat <<EOF > /tmp/header.txt
Name    Version         Rev    Tracking       Publisher   Notes
core22  20250923        2139   latest/stable  canonical✓  base
lxd     5.21.4-7b6bd68  36153  5.21/stable    canonical✓  -
snapd   2.72            25577  latest/stable  canonical✓  snapd
EOF
cat /tmp/header.txt
echo -e "-------------------------------------------------------------"

# delay time
sleep 5

function install {
    # download images
    wget "$repo/core22_2139.assert"
    wget "$repo/core22_2139.snap"
    wget "$repo/lxd_36153.assert"
    wget "$repo/lxd_36153.snap"
    wget "$repo/snapd_25577.assert"
    wget "$repo/snapd_25577.snap"

    # install images
    [ -f core22_2139.assert ] && snap ack core22_2139.assert
    [ -f core22_2139.snap ] && snap install core22_2139.snap

    [ -f snapd_25577.assert ] && snap ack snapd_25577.assert
    [ -f snapd_25577.snap ] && snap install snapd_25577.snap

    [ -f lxd_36153.assert ] && snap ack lxd_36153.assert
    [ -f lxd_36153.snap ] && snap install lxd_36153.snap
}

# remove old dir
rm -rf /tmp/snap-files/ &> /dev/null

# create new temp dir
mkdir /tmp/snap-files/

# change dir
cd /tmp/snap-files/

# run install function
install