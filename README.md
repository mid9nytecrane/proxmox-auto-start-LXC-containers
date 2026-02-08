# Proxmox Container Manager

A simple bash utility to monitor and automatically manage LXC containers on Proxmox VE hosts.

## Overview

This script checks the status of all Proxmox containers and automatically starts any that are stopped, providing clear visual feedback for each operation.

## Features

- ✅ Lists all containers with their current status
- ✅ Automatically starts stopped containers
- ✅ Visual feedback with status indicators
- ✅ Error handling with actionable messages

## Requirements

- Proxmox VE host
- Bash shell
- Root or sudo privileges (for `pct` commands)

## Installation

1. Clone the repository:
```bash
git clone https://github.com/mid9nytecrane/proxmox-auto-start-LXC-containers.git
cd proxmox-auto-start-LXC-containers
```

2. Make the script executable:
```bash
chmod +x proxmox_container.sh
```

## Usage

Run the script with appropriate permissions:

```bash
# With sudo
sudo ./proxmox_container.sh

# Or as root
./proxmox_container.sh
```

### Example Output

```
--- Container (LXC) Status ---
Checking Container: 100 (webserver) - Status: running
✅Container 100 (webserver) is running...
-----------------------------------
Checking Container: 101 (database) - Status: stopped
Container 101 (database) is not running. Attempting to start...
✅Successfully started Container 101 (database).
-----------------------------------
```

## How It Works

1. Queries all containers using `pct list`
2. Iterates through each container
3. Checks the status of each container
4. Automatically starts any stopped containers
5. Reports success or failure with clear messages

## Manual Container Management

```bash
# List all containers
pct list

# Check specific container status
pct status <VMID>

# Manually start a container
pct start <VMID>

# Manually stop a container
pct stop <VMID>
```

## Troubleshooting

**Permission denied errors:**
- Ensure you're running with sudo or as root
- Verify `pct` command is available in your PATH

**Container fails to start:**
- Check container logs: `pct enter <VMID>` or `journalctl -u pve-container@<VMID>`
- Verify container configuration: `pct config <VMID>`
- Check Proxmox system logs: `/var/log/pve/tasks/`

## License

MIT
