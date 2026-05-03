# NetCheck

A simple Bash script to perform port scans on a target host and optionally send results to a Telegram bot.

## Features
- Scans a defined list of ports.
- Logs results to a local file (`/tmp/port_scan.log`).
- Displays real-time results in the terminal.
- Optional Telegram alerts for remote monitoring.

## Usage
1.  **Configure:** Edit `net-health.sh` to set your `HOST`, `PORTS`, and Telegram credentials if needed.
2.  **Run:**
    ```bash
    bash net-health.sh
    ```

## Requirements
- `nc` (netcat)
- `curl` (for Telegram alerts)

## Author
Mikael Todd
