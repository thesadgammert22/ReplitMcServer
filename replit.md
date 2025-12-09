# EaglercraftX 1.12.2 Server

## Overview
This is an EaglercraftX 1.12.2 Minecraft server that allows players to connect via web browsers using the Eaglercraft client. The server uses BungeeCord with the EaglercraftX plugin to handle WebSocket connections, and includes backwards compatibility plugins to support clients from various Minecraft versions.

## Architecture
- **Backend Server**: Paper 1.12.2 Minecraft server running on port 25565 (internal)
- **Proxy**: BungeeCord with EaglercraftXBungee plugin
- **WebSocket Listener**: Port 5000 (public-facing, handles Eaglercraft client connections)
- **HTTP Server**: Enabled on the same port to serve a landing page
- **Version Compatibility**: ViaVersion + ViaBackwards + ViaRewind (supports 1.7.x through latest clients)

## Project Structure
```
Protocol340/
├── bungee/                    # BungeeCord proxy server
│   ├── plugins/
│   │   └── EaglercraftXBungee/  # Eaglercraft plugin
│   │       ├── listeners.yml    # WebSocket listener config (port 5000)
│   │       ├── settings.yml     # Plugin settings
│   │       └── web/             # Web files served via HTTP
│   ├── config.yml             # BungeeCord config
│   └── bungee.jar             # BungeeCord executable
├── server/                    # Backend Minecraft server
│   ├── paper-1.12.2-1620.jar  # Paper 1.12.2 server (required for plugins)
│   ├── plugins/               # Server plugins
│   │   ├── ViaVersion.jar     # Protocol translation (v5.2.1)
│   │   ├── ViaBackwards.jar   # Older version support (v5.2.1)
│   │   └── ViaRewind.jar      # Legacy version support 1.7-1.8 (v4.0.5)
│   ├── server.properties      # Server configuration
│   └── world/                 # World data
└── start.sh                   # Startup script
```

## Configuration Files
- `Protocol340/bungee/plugins/EaglercraftXBungee/listeners.yml` - WebSocket and HTTP server config
- `Protocol340/bungee/plugins/EaglercraftXBungee/settings.yml` - Plugin settings
- `Protocol340/bungee/config.yml` - BungeeCord proxy configuration
- `Protocol340/server/server.properties` - Minecraft server settings

## Running the Server
The server starts automatically via the `start.sh` script which:
1. Starts the backend Minecraft server
2. Waits for initialization
3. Starts BungeeCord with the EaglercraftX plugin

## Connecting to the Server
1. Open any EaglercraftX 1.12.2 compatible client
2. Go to Multiplayer
3. Add a new server with the WebSocket address shown on the landing page
4. Connect and play!

## Recent Changes
- Configured EaglercraftXBungee to listen on port 5000 (Replit's web port)
- Enabled HTTP server to serve landing page
- Created startup script for Replit environment
- Added landing page with connection instructions

## Notes
- Server runs in offline mode (no Mojang authentication)
- The BungeeCord build warning is cosmetic and can be ignored
- Voice chat is disabled by default (can be enabled in listeners.yml)
