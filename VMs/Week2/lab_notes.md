# Week 2 – Ubuntu Server VM Installation

## VM Configuration

- Name: Ubuntu-Server
- Type: Linux
- Version: Ubuntu (64-bit)
- RAM: 2048 MB
- CPU: 2 Cores
- Disk: VDI, Dynamically Allocated, 30 GB
- ISO: ubuntu-22.04-live-server-amd64.iso

## Installation Steps

1. Created VM in VirtualBox with specs above.
2. Attached Ubuntu Server ISO to optical drive.
3. Ran through installer:
   - Language: English
   - Note: Username `admin` was rejected by the installer as a reserved/existing system name, so `admin1` was used instead.
   - Password set as configured.
4. Installed OpenSSH Server manually post-install using: sudo apt install openssh-server -y
   sudo systemctl enable ssh --now
5. Verified SSH service active via `systemctl status ssh`.
6. Configured network adapter (NAT) to match Windows VM setup.
7. Took snapshot named "Clean Install – Ubuntu Server" after configuration was complete.

## Issues Encountered

- Installer initially crashed with a kernel panic during boot; resolved by [whatever fixed it for you — e.g., verifying ISO checksum, adjusting VM settings].
- APT upgrade hit a 403 Forbidden error from regional mirror (ph.archive.ubuntu.com); can be resolved by switching to the main Ubuntu archive mirror if needed later.

## Screenshots

See attached in this folder:

- VM settings screen
- Successful OS login
