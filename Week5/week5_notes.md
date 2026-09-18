| Command                                               | Short explanation                                    |
| ----------------------------------------------------- | ---------------------------------------------------- |
| `systemctl get-default`                               | Shows the default systemd boot target.               |
| `systemctl list-units --type=target`                  | Lists active target units.                           |
| `sudo systemctl isolate rescue.target`                | Switches the system to rescue/maintenance mode.      |
| `sudo systemctl isolate multi-user.target`            | Returns the system to normal multi-user mode.        |
| `systemctl list-units --type=service --state=running` | Lists currently running services.                    |
| `systemctl status ssh`                                | Displays the current status of the SSH service.      |
| `sudo systemctl start ssh`                            | Starts the SSH service.                              |
| `sudo systemctl stop ssh`                             | Stops the SSH service.                               |
| `sudo systemctl restart ssh`                          | Restarts the SSH service.                            |
| `sudo systemctl enable ssh`                           | Configures SSH to start automatically at boot.       |
| `sudo systemctl disable ssh`                          | Prevents SSH from automatically starting at boot.    |
| `systemctl is-enabled ssh`                            | Checks whether SSH is enabled at boot.               |
| `journalctl -u ssh --since "5 minutes ago"`           | Displays recent SSH service logs.                    |
| `sudo apt update`                                     | Updates the package information.                     |
| `sudo apt install apache2 vsftpd -y`                  | Installs Apache and vsftpd.                          |
| `systemctl status apache2`                            | Checks the Apache service status.                    |
| `sudo systemctl enable apache2`                       | Configures Apache to start automatically at boot.    |
| `systemctl is-enabled apache2`                        | Checks Apache's boot configuration.                  |
| `systemctl status vsftpd`                             | Checks the vsftpd service status.                    |
| `sudo systemctl enable vsftpd`                        | Enables vsftpd to start automatically at boot.       |
| `sudo systemctl disable vsftpd`                       | Prevents vsftpd from automatically starting at boot. |
| `systemctl is-enabled vsftpd`                         | Checks whether vsftpd is enabled at boot.            |
| `sudo systemctl start vsftpd`                         | Manually starts the vsftpd service.                  |
| `sudo systemctl stop vsftpd`                          | Stops the vsftpd service.                            |
| `sudo reboot`                                         | Restarts the Ubuntu Server.                          |
