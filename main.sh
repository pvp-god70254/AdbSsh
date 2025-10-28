adb devices
read -p "ipv(4/6): " bind
read -p "port: " port

adb -s "$bind:$port" shell