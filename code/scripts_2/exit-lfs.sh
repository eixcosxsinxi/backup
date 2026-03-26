#!/bin/bash
# exit-lfs.sh
# Unmount virtual filesystems and restore screen blanking

# Unmount virtual filesystems in reverse order
if mountpoint -q $LFS/dev/shm; then
    umount -v $LFS/dev/shm
fi

umount -v $LFS/run
umount -v $LFS/sys
umount -v $LFS/proc
umount -v $LFS/dev/pts
umount -v $LFS/dev

# Restore screen blanking and DPMS
xset s on
xset +dpms
setterm -blank 10   # default 10 minutes, change if needed
