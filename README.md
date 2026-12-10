# NetBird (host) for umbrelOS

A one-app Umbrel community app store. It runs the official NetBird client in kernel mode on the host network, like Umbrel's Tailscale app. umbrelOS gets a real `wt0` interface, so the Umbrel can reach your other NetBird devices and they can reach it.

Umbrel's official NetBird app uses NetBird's rootless (netstack) image instead. With that one, your devices can reach the Umbrel, but the Umbrel can't reach them.

Approach based on [schlichtercode/umbrel-community-netbird](https://github.com/schlichtercode/umbrel-community-netbird), trimmed down.

## Install

1. **Remove what would clash.** Uninstall Umbrel's official NetBird app (both apps want `wt0` and UDP port 51820). If the Tailscale app is installed, remove it too: its firewall rules can block NetBird traffic.
2. **Add this store.** In Umbrel: App Store → `⋯` (top right) → Community App Stores → paste this repo's URL → Add.
3. **Install** "NetBird (host)" from the new "NetBird Host" store.
4. **Create a setup key** in the NetBird dashboard: Setup Keys → Create Setup Key (one-off is fine).
5. **Give the key to the app.** In Umbrel: Settings → Advanced settings → Terminal → umbrelOS, then run:

   ```sh
   echo 'YOUR-SETUP-KEY' | sudo tee ~/umbrel/app-data/nbhost-netbird/data/netbird/setup-key > /dev/null
   ```

6. **Restart the app** (right-click its icon → Restart). Open the app: the page should show `Management: Connected` and `Interface type: Kernel`.
7. **Optional:** delete the key file once the Umbrel shows up as a peer in the dashboard:

   ```sh
   sudo rm ~/umbrel/app-data/nbhost-netbird/data/netbird/setup-key
   ```

Check from the umbrelOS terminal: `ip -br addr show wt0` shows the NetBird IP, and `ping <NetBird IP of another device>` works if your access policies allow it.

## Update NetBird

On GitHub: **Actions → Update NetBird → Run workflow** (leave the version empty for the latest release). It pins the exact image and bumps the app version. Then update the app in Umbrel as usual.

Check NetBird's release notes before big jumps; some releases change settings.

Without the Action: edit the version in `nbhost-netbird/docker-compose.yml` and `nbhost-netbird/umbrel-app.yml` by hand.

## Good to know

- Runs as root with host networking, like the Tailscale app. That's what gives umbrelOS the `wt0` interface.
- NetBird DNS is turned off (it can't change umbrelOS's DNS from a container), so reach other devices by NetBird IP.
- Your setup key never goes in this repo. It only lives on the Umbrel.
- Uninstalling the app deletes its data. The Umbrel then shows as offline in the NetBird dashboard; delete the peer there.
