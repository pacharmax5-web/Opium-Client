#!/bin/bash

# Loop indefinitely
while true; do
    # Clear the screen for fresh output
    clear

    # Check if ping command is available
    if ! command -v ping &> /dev/null; then
        echo "Ping command not found."
        exit 1
    fi

    # Ping test (Google DNS used for this)
    PING_RESULT=$(ping -n 4 8.8.8.8)

    # Display Ping Results
    echo "Ping Results:"
    if [[ "$PING_RESULT" == *"Average"* ]]; then
        AVG_TIME=$(echo "$PING_RESULT" | grep "Average" | awk -F'=' '{print $2}' | tr -d ' ms')
        echo "Avg: $AVG_TIME ms"
    else
        echo "Ping failed or network is down."
    fi

    # Display Network IP Address (using ipconfig for Windows)
    echo "--------------------------------------------"
    IP_ADDR=$(ipconfig | grep "IPv4" | awk '{print $14}' | head -n 1)
    echo "IP Address: $IP_ADDR"

    # Display Wi-Fi Signal Strength (for Wi-Fi interfaces on Windows)
    echo "--------------------------------------------"
    NETSH_RESULT=$(netsh wlan show interfaces)
    WIFI_STRENGTH=$(echo "$NETSH_RESULT" | grep "Signal" | awk '{print $3"%"}')

    if [ -z "$WIFI_STRENGTH" ]; then
        echo "Wi-Fi Signal Strength: N/A (No Wi-Fi adapter found)"
    else
        echo "Wi-Fi Signal Strength: $WIFI_STRENGTH"
    fi

    echo "--------------------------------------------"

    # Wait for 5 seconds before the next iteration
    sleep 5
done


