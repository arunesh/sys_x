# Find out where a disk was mounted prior to boot (if not added to fstab).
lsblk -o NAME,UUID,FSTYPE,SIZE,MOUNTPOINTS

# Search prior boot logs -b = prior and -1 = last bootg
journalctl -b -1 | grep -i "mount"
journalctl -b -1 | grep -i "mount" | grep -i "sdb"
journalctl -b -1 | grep -i "mount" | grep -i "sdc"



# find the disk uuid
sudo blkid /dev/sdc
# /dev/sdc: UUID="b4904017-48d2-48f9-a6b1-222343e45702" BLOCK_SIZE="4096" TYPE="ext4"
