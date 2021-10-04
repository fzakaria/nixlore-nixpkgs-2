From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pipewire: fix build on AArch64
Date: Mon, 04 Oct 2021 22:25:46 +0000
Message-ID: <140514.c933902776@nixpkgs.nixlore.dev>
In-Reply-To: <140514@nixpkgs.nixlore.dev>
References: <140514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140514#issuecomment-933902776
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 140514` run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  42 packages marked as broken and skipped:

- burpsuite
- chromium
- chromiumBeta
- chromiumDev
- fast-cli
- libsForQt512.kde-cli-tools
- libsForQt512.kdeplasma-addons
- libsForQt512.khotkeys
- libsForQt512.kinfocenter
- libsForQt512.kmenuedit
- libsForQt512.krohnkite
- libsForQt512.kwin
- libsForQt512.kwin-dynamic-workspaces
- libsForQt512.kwin-tiling
- libsForQt512.parachute
- libsForQt512.plasma-browser-integration
- libsForQt512.plasma-desktop
- libsForQt512.plasma-disks
- libsForQt512.plasma-workspace
- libsForQt512.powerdevil
- libsForQt512.systemsettings
- libsForQt512.xdg-desktop-portal-kde
- libsForQt514.kde-cli-tools
- libsForQt514.kdeplasma-addons
- libsForQt514.khotkeys
- libsForQt514.kinfocenter
- libsForQt514.kmenuedit
- libsForQt514.krohnkite
- libsForQt514.kwin
- libsForQt514.kwin-dynamic-workspaces
- libsForQt514.kwin-tiling
- libsForQt514.parachute
- libsForQt514.plasma-browser-integration
- libsForQt514.plasma-desktop
- libsForQt514.plasma-disks
- libsForQt514.plasma-workspace
- libsForQt514.powerdevil
- libsForQt514.systemsettings
- libsForQt514.xdg-desktop-portal-kde
- puppeteer-cli
- sharedown
- ungoogled-chromium

  85 packages built:

- adapta-gtk-theme
- icedtea_web (icedtea8_web)
- chrome-gnome-shell
- empathy
- firefox (firefox-wrapper ,firefoxWrapper)
- firefox-esr (firefox-esr-wrapper)
- firefox-esr-78-unwrapped
- firefox-esr-91
- firefox-esr-91-unwrapped
- firefox-esr-wayland
- firefox-unwrapped
- firefox-wayland
- gnome.cheese
- gnome.gnome-contacts
- gnome.gnome-control-center
- gnome.gnome-remote-desktop
- gnome.gnome-session
- gnome.gnome-shell
- gnome.gnome-terminal
- gnome.gnome-tweak-tool
- gnome.gpaste
- gnome.mutter
- gnome.mutter338
- gnome.pomodoro
- gnomeExtensions.easyScreenCast
- gnomeExtensions.gsconnect
- gnomeExtensions.night-theme-switcher
- gnomeExtensions.system-monitor
- helvum
- kde-cli-tools (libsForQt5.kde-cli-tools)
- kdeplasma-addons (libsForQt5.kdeplasma-addons)
- kdev-php
- kdev-python
- kdevelop
- kdevelop-unwrapped
- kinfocenter (libsForQt5.kinfocenter)
- kmenuedit (libsForQt5.kmenuedit)
- krohnkite (libsForQt5.krohnkite)
- kwin (libsForQt5.kwin)
- kwin-dynamic-workspaces (libsForQt5.kwin-dynamic-workspaces)
- kwin-tiling (libsForQt5.kwin-tiling)
- libsForQt5.khotkeys
- libsForQt5.parachute
- plasma-browser-integration (libsForQt5.plasma-browser-integration)
- plasma-desktop (libsForQt5.plasma-desktop)
- libsForQt5.plasma-disks
- plasma-workspace (libsForQt5.plasma-workspace)
- powerdevil (libsForQt5.powerdevil)
- systemsettings (libsForQt5.systemsettings)
- xdg-desktop-portal-kde (libsForQt5.xdg-desktop-portal-kde)
- monitor
- obs-studio
- pantheon.elementary-greeter
- pantheon.elementary-gsettings-schemas
- pantheon.elementary-session-settings
- pantheon.gala
- pantheon.switchboard-plug-a11y
- pantheon.switchboard-plug-mouse-touchpad
- pantheon.switchboard-plug-pantheon-shell
- pantheon.switchboard-plug-security-privacy
- pantheon.switchboard-with-plugs
- pantheon.wingpanel
- pantheon.wingpanel-applications-menu
- pantheon.wingpanel-indicator-a11y
- pantheon.wingpanel-indicator-bluetooth
- pantheon.wingpanel-indicator-datetime
- pantheon.wingpanel-indicator-keyboard
- pantheon.wingpanel-indicator-network
- pantheon.wingpanel-indicator-nightlight
- pantheon.wingpanel-indicator-notifications
- pantheon.wingpanel-indicator-power
- pantheon.wingpanel-indicator-session
- pantheon.wingpanel-indicator-sound
- pantheon.wingpanel-with-indicators
- phoc
- phosh
- pipewire
- slimerjs
- tdesktop
- vimix-gtk-themes
- wacomtablet
- whitesur-gtk-theme
- xdg-desktop-portal
- xdg-desktop-portal-gtk
- xdg-desktop-portal-wlr
