# Black-Proxy

Black-Proxy is a minimalist, smart wrapper for Linux environments designed to route specific commands (like `apt`, `curl`, `wget`, or custom scripts) through a designated proxy port. It executes tasks in an isolated environment, ensuring your global network configurations remain untouched after the process is completed.

## 🚀 Step 1: Forwarding Local Proxy to the Server (Reverse Tunnel)

Before installing or using Black-Proxy, you need to deliver an active proxy to your target Linux server. If you are using a proxy client (like **V2rayN**) on your local machine (e.g., listening on port `10808`), you can forward this port to your remote server using an SSH Reverse Tunnel.

Run the following command from your **local machine**:

```bash
ssh -R 10808:127.0.0.1:10808 root@<Iran_ip>
```
*Note: Replace `<Iran_ip>` with your actual server IP address.*

## ⚡ Step 2: One-Click Installation

Once the proxy is active on your server, you can install Black-Proxy using this simple one-liner. Connect to your remote server and run:

```bash
cat << 'EOF' | sudo tee /usr/local/bin/black-proxy > /dev/null
#!/bin/bash
echo -e "\033[1;37m"
echo "======================================"
echo "             BLACK-PROXY              "
echo "======================================"
echo -e "\033[0m"

read -p "Proxy Port (e.g., 10808): " PORT
read -p "Command: " CMD
echo "--------------------------------------"

PROXY="http://127.0.0.1:$PORT"

if [[ "$CMD" == *"apt "* ]]; then
    if [[ "$CMD" == sudo* ]]; then
        FINAL_CMD="${CMD/sudo apt /sudo apt -o Acquire::http::Proxy=\"$PROXY\" -o Acquire::https::Proxy=\"$PROXY\" }"
    else
        FINAL_CMD="${CMD/apt /apt -o Acquire::http::Proxy=\"$PROXY\" -o Acquire::https::Proxy=\"$PROXY\" }"
    fi
else
    if [[ "$CMD" == sudo* ]]; then
        FINAL_CMD="${CMD/sudo /sudo http_proxy=\"$PROXY\" https_proxy=\"$PROXY\" }"
    else
        FINAL_CMD="(export http_proxy=\"$PROXY\" https_proxy=\"$PROXY\"; eval \"$CMD\")"
    fi
fi

eval "$FINAL_CMD"

echo -e "\033[1;37m"
echo "--------------------------------------"
echo "Process Executed. Proxy Env Cleared."
echo "======================================"
echo -e "\033[0m"
EOF
sudo chmod +x /usr/local/bin/black-proxy
```

## 🛠️ Usage

Simply type the tool's name anywhere in your terminal:

```bash
black-proxy
```

The script will prompt you for the required inputs.
**Example Output:**
```text
======================================
             BLACK-PROXY              
======================================
Proxy Port (e.g., 10808): 10808
Command: apt update
--------------------------------------
... [Update process runs exclusively through the proxy] ...
--------------------------------------
Process Executed. Proxy Env Cleared.
======================================
```

## 🗑️ Uninstallation

To completely remove Black-Proxy from your system, simply run the following command to delete the executable:

```bash
sudo rm /usr/local/bin/black-proxy
```
