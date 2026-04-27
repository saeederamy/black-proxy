cat << 'EOF' | sudo tee /usr/local/bin/black-proxy > /dev/null
#!/bin/bash
# تنظیم رنگ سفید برای متن روی پس‌زمینه پیش‌فرض مشکی ترمینال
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
