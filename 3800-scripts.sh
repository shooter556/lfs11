#!/bin/sh
set -eu

source config_lfs.sh

cd $LFS/etc
mkdir -p rc0.d rc1.d rc2.d rc3.d rc4.d rc5.d rc6.d init.d rcS.d
cd $LFS/tmp/sources
tar xzf sysvinit-2.75.tar.gz
cd sysvinit-2.75
cp debian/etc/init.d/rc $LFS/etc/init.d
cd ..
rm -rf sysvinit-2.75

cat > $LFS/etc/init.d/rcS << 'EOF'
#!/bin/sh
# Begin /etc/init.d/rcS

runlevel=S
prelevel=N
umask 022
export runlevel prevlevel

trap ":" INT QUIT TSTP

for i in /etc/rcS.d/S??*
do
    if [ ! -f "$i" ]; then
        continue
    fi
    $i start
done

# End /etc/init.d/rcS
EOF

cat > $LFS/etc/init.d/reboot << 'EOF'
#!/bin/sh
# Begin /etc/init.d/reboot

echo -n "System reboot in progress..."

/sbin/reboot -d -f -i

# End /etc/init.d/reboot
EOF

cat > $LFS/etc/init.d/halt << 'EOF'
   #!/bin/sh
   # Begin /etc/init.d/halt

   /sbin/halt -d -f -i -p

   # End /etc/init.d/halt
EOF

cat > $LFS/etc/init.d/mountfs << 'EOF'
#!/bin/sh
# Begin /etc/init.d/mountfs

check_status()
{
  if [ $? = 0 ]
  then
    echo "OK"
  else
    echo "FAILED"
  fi
}

echo -n "Remounting root file system in read-write mode..."
/sbin/mount -n -o remount,rw /
check_status

> /etc/mtab
/sbin/mount -f -o remount,rw /

echo -n "Mounting proc file system..."
/sbin/mount proc
check_status

# End /etc/init.d/mountfs
EOF

cat > $LFS/etc/init.d/umountfs << 'EOF'
#!/bin/sh
# Begin /etc/init.d/umountfs

check_status()
{
  if [ $? = 0 ]
  then
    echo "OK"
  else
    echo "FAILED"
  fi
}
echo -n "Unmounting file systems..."
/sbin/umount -a -r
check_status

echo -n "Remounting root file system in read-only mode..."
/sbin/mount -o remount,ro /
check_status

# End /etc/init.d/umountfs
EOF

cat > $LFS/etc/init.d/sendsignals << 'EOF'
#!/bin/sh
# Begin /etc/init.d/sendsignals

check_status()
{
  if [ $? = 0 ]
  then
    echo "OK"
  else
    echo "FAILED"
  fi
}
echo -n "Sending all processes the TERM signal..."
/sbin/killall5 -15
check_status

echo -n "Sending all processes the KILL signal..."
/sbin/killall5 -9
check_status
EOF

cd $LFS/etc/init.d
chmod -v 755 reboot halt mountfs umountfs sendsignals rcS
cd ../rc6.d; ln -svf ../init.d/umountfs S90umountfs
ln -svf ../init.d/reboot S99reboot
ln -svf ../init.d/sendsignals S80sendsignals
cd ../rc0.d; ln -svf ../init.d/umountfs S90umountfs
ln -svf ../init.d/halt S99halt
ln -svf ../init.d/sendsignals S80sendsignals
cd ../rcS.d; ln -svf ../init.d/mountfs S10mountfs

mkswap /dev/hdb1
cat > $LFS/etc/fstab << 'EOF'
/dev/hdb1 none swap sw 0 0
/dev/hdb2 / ext2 defaults 0 1
proc /proc proc defaults 0 0
EOF
