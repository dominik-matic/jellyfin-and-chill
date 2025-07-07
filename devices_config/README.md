# Jellyfin External Device Auto-Mounting

This component automates mounting external storage devices and bind-mounting media directories into your Jellyfin library when you plug in the drive.

## Overview

When you connect an external SSD (or any other storage), this system:

1. Automatically mounts the filesystem to a target directory (e.g., `/mnt/ssd`) via systemd.
2. Automatically performs a bind mount to map a subdirectory (e.g., `/mnt/ssd/Movies`) into your Jellyfin media folder (e.g., `jellyfin_and_chill/media/ssd`).
3. Cleans up the mount and bind mount when the device is unplugged.

This ensures Jellyfin can always see your external media as soon as it’s connected, without requiring manual intervention.

---

## How It Works

There are three template files used to generate configuration:

- `udev-rules.template`  
  Udev rules trigger systemd mount units on device plug/unplug events.

- `device-mount.template`  
  A systemd mount unit that mounts the device filesystem to your chosen location.

- `bind-mount.template`  
  A systemd mount unit that bind-mounts a subdirectory of the device into the Jellyfin media folder.

From these templates, `.rules` and `.mount` files are generated and placed in the `generated` directory. These are then symlinked into `/etc/systemd/system/` and `/etc/udev/rules.d/`, and systemd and udev are reloaded to apply the changes.

---

## Configuration

All configuration is done via `mounts.conf`:

```bash
# DEVICE MOUNTS
DEV_MNT_POINTS=( "/mnt/ssd" )
DEV_UUIDS=( "869A-4320" )
DEV_FS_TYPES=( "exfat" )
EXTRA_OPTSS=( "uid=1000,gid=1000" )

# BIND MOUNTS
SOURCE_DEVICE_MOUNT_IDXS=( 0 )
DEVICE_MEDIA_SUBDIRS=( "Movies" )
JELLYFIN_MEDIA_SUBDIRS=( "ssd" )
BIND_EXTRA_OPTSS=( "" )
```

### Variables

- **DEV_MNT_POINTS**  
  List of mount points for the devices (e.g., `/mnt/ssd`, `/mnt/usb2`).

- **DEV_UUIDS**  
  Filesystem UUIDs of your devices.

- **DEV_FS_TYPES**  
  Filesystem types (e.g., `exfat`, `ext4`).

- **EXTRA_OPTSS**  
  Extra mount options for each device (`uid`, `gid`, etc).

- **SOURCE_DEVICE_MOUNT_IDXS**  
  Index of the source device for each bind mount, e.g. to create a bind mount from a device listed first in **DEV_UUIDS** list, you would put 0 here.

- **DEVICE_MEDIA_SUBDIRS**  
  Subdirectory within the device to bind mount (e.g., `Movies`).

- **JELLYFIN_MEDIA_SUBDIRS**  
  Name of the destination subdirectory under `jellyfin_and_chill/media/`.

- **BIND_EXTRA_OPTSS**  
  Any extra bind mount options.

---

## Workflow

1. Edit `mounts.conf` to define your devices and bind mounts.
2. Run the installation script to generate all configuration and install it:

   ```bash
   sudo ./manage_devices_config install
   ```
3. Test by plugging in your device.
   - The device mount and bind mount should activate automatically.

---

## Notes

- You can add multiple devices and bind mounts by extending the list in `mounts.conf`
- Use `systemctl status <mount-unit>` to troubleshoot mount failures
- If you remove a device, the corresponding `.mount` unit stops automatically
- You can run `sudo ./manage_devices_config uninstall` to undo the installation
