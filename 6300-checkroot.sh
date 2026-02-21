#!/bin/sh
set -eu

source config_lfs.sh

cat > /etc/init.d/checkroot << 'EOF'
#!/bin/sh
# Begin /etc/init.d/checkroot

echo "Activating swap..."
/sbin/swapon -av

if [ -f /fastboot ]
then
  echo "Fast boot, no file system check"
else
  mount -n -o remount,ro /
  if [ $? = 0 ]
  then
    if [ -f /forcecheck ]
    then
      force="-f"
    else
      force=""
    fi

    echo "Checking root file system..."
    fsck $force -a /

    if [ $? -gt 1 ]
    then
      echo
      echo "fsck failed. Please repair your file system manually by"
      echo "running fsck without the -a option"

      echo "Please note that the file system is currently mounted in"
      echo "read-only mode."
      echo
      echo "I will start sulogin now. CTRL+D will reboot your system."
      /sbin/sulogin
      /reboot -f
    fi
  else
    echo "Cannot check root file system because it is not mounted in"
    echo "read-only mode."
  fi
fi

# End /etc/init.d/checkroot
EOF

Awk_fly '/^# Begin/{print "\"Deactivating swap...\""; print "/sbin/swapoff -av"; next}1' /etc/init.d/umountfs

chmod 755 /etc/init.d/checkroot
cd /etc/rcS.d
ln -sv ../init.d/checkroot S05checkroot
