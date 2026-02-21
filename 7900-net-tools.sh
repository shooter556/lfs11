#!/bin/sh
set -eu

source config_lfs.sh

cd $LFS_SRC
tar_ball=net-tools-1.53.tar.gz
dir_name=$(Get_dir $tar_ball)
tar xzf $tar_ball

# Begin deployment
pushd $dir_name

yes "" | make
make install

popd

# After deployment
rm -rf $dir_name

cat > /etc/init.d/localnet << 'EOF'
#!/bin/sh
# Begin /etc/init.d/localnet

check_status()
{
  if [ $? = 0 ]
  then
    echo "OK"
  else
    echo "FAILED"
  fi
}

echo -n "Setting up loopback device..."
/sbin/ifconfig lo 127.0.0.1
check_status

echo -n "Setting up hostname..."
/bin/hostname --file /etc/hostname
check_status

# End /etc/init.d/localnet
EOF

chmod 755 /etc/init.d/localnet
cd /etc/rcS.d; ln -sv ../init.d/network S03localnet

echo "lfs10" > /etc/hostname

cat > /etc/hosts << 'EOF'
# Begin /etc/hosts
127.0.0.1 localhost
192.168.50.201 lfs10.captain.com lfs10
# End /etc/hosts
EOF

cat > /etc/init.d/ethnet << 'EOF'
#!/bin/sh
# Begin /etc/init.d/ethnet

check_status()
{
  if [ $? = 0 ]
  then
    echo "OK"
  else
    echo "FAILED"
  fi
}

/sbin/ifconfig eth0 192.168.50.201
check_status

# End /etc/init.d/ethnet
EOF

chmod 755 /etc/init.d/ethnet
cd /etc/rc2.d
ln -svf ../init.d/ethnet S10ethnet
ln -svf ../init.d/localnet S05localnet

/etc/init.d/localnet
/etc/init.d/ethnet
