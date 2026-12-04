# from a nixos live usb install instructions

```bash
sudo -i
export NIX_CONFIG="experimental-features = nix-command flakes"
nix-shell -p git
git clone -b preservation https://github.com/mothmothmoth/nix-stuff /tmp/nixos-config
cd /tmp/nixos-conifg
```

check target disk id for your host to make sure its accurate via `ls -l /dev/disk/by-id`

```bash
nix run github:nix-community/disko/latest -- \
    --mode destroy,format,mount --flake .#HOST
findmnt -R /mnt
```

prepare persistent files!

```bash
mkdir -p /mnt/persistent/secrets /mnt/persistent/home/jesse
nix-shell -p mkpasswd
mkpasswd -m yescrypt > /mnt/persistent/secrets/jesse.hash
chmod 700 /mnt/persistent/secrets
chmod 600 /mnt/persistent/secrets/jesse.hash
cp -r /tmp/nixos-config /mnt/persistent/home/jesse/nixos-config
chown -R 1000:100 /mnt/persistent/home/jesse
```

time to install! get chaotic nyx keys from https://github.com/chaotic-cx/nyx

```bash
nixos-install --flake .#HOST --no-root-passwd \
    --option extra-substituters "https://nyx-cache.chaotic.cx/" \
    --option extra-trusted-public-keys "KEY"

umount -R /mnt
reboot
```

done :>
