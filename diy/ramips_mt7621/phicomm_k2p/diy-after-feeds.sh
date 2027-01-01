#!/bin/bash

# K2P: use the closed-source MTK MT7615D driver instead of the open mt76 driver
sed -i 's/kmod-mt7615e kmod-mt7615-firmware/kmod-mt7615d kmod-mt7615d_dbdc/g' target/linux/ramips/image/mt7621.mk

# Modify default IP
sed -i 's/192.168.1.1/192.168.2.1/g' package/base-files/files/bin/config_generate

# Modify default hostname
sed -i 's/OpenWrt/Railgun/g' package/base-files/files/bin/config_generate

# Enable 802.11r (fast roaming)
sed -i 's/FtSupport=0/FtSupport=1/g' package/lean/mt/drivers/mt_wifi/files/mt7615.1.2G.dat
sed -i 's/FtSupport=0/FtSupport=1/g' package/lean/mt/drivers/mt_wifi/files/mt7615.1.5G.dat
