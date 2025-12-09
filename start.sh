#!/bin/bash

# Moves into the main Protocol340 directory
cd Protocol340

echo "Starting EaglercraftX 1.12.2 Server..."

# Starts BungeeCord
cd bungee
echo "Starting BungeeCord with EaglercraftX on port 5000..."
java -Deaglerxbungee.stfu=true -Xmx128M -jar bungee.jar &
BUNGEE_PID=$!

echo "Waiting for BungeeCord to initialize..."
sleep 10

# Moves to the Minecraft backend server directory (Protocol340/server)
cd ../server
echo "Starting backend Minecraft server (commands like /op work here)..."
echo "=========================================="
echo "Type server commands here (op, help, etc)"
echo "=========================================="

# 🚨 THE CRITICAL FIX: Executes the Minecraft server using the Java 8 executable.
# The path '../../java8/...' goes up two directories to reach the 'java8' folder.
../../java8/jre8/bin/java -Djline.terminal=jline.UnsupportedTerminal -Xmx512M -jar paper-1.12.2-1620.jar nogui

SERVER_EXIT=$?

echo "Server exited with code: $SERVER_EXIT"
kill $BUNGEE_PID 2>/dev/null