From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] egl-wayland: 1.1.4 -> 1.1.6, fix pkg-config file
Date: Mon, 01 Feb 2021 14:11:19 +0000
Message-ID: <111541.c770885426@nixpkgs.nixlore.dev>
In-Reply-To: <111541@nixpkgs.nixlore.dev>
References: <111541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111541#issuecomment-770885426
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 111541` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

27 packages marked as broken and skipped:

- libsForQt512.kde-cli-tools
- libsForQt512.kdeplasma-addons
- libsForQt512.khotkeys
- libsForQt512.kmenuedit
- libsForQt512.krohnkite
- libsForQt512.kwin
- libsForQt512.kwin-dynamic-workspaces
- libsForQt512.kwin-tiling
- libsForQt512.plasma-desktop
- libsForQt512.plasma-disks
- libsForQt512.plasma-workspace
- libsForQt512.powerdevil
- libsForQt512.systemsettings
- libsForQt514.kde-cli-tools
- libsForQt514.kdeplasma-addons
- libsForQt514.khotkeys
- libsForQt514.kmenuedit
- libsForQt514.krohnkite
- libsForQt514.kwin
- libsForQt514.kwin-dynamic-workspaces
- libsForQt514.kwin-tiling
- libsForQt514.plasma-desktop
- libsForQt514.plasma-disks
- libsForQt514.plasma-workspace
- libsForQt514.powerdevil
- libsForQt514.systemsettings
- xmonad_log_applet

  94 packages failed to build and are new build failures:

- adapta-gtk-theme: log was empty
- cage: log was empty
- cagebreak: log was empty
- chrome-gnome-shell: log was empty
- gnome3.gdm: log was empty
- gnome3.gnome-applets: log was empty
- gnome3.gnome-control-center: log was empty
- (gnome3.gnome_control_center): log was empty
- gnome3.gnome-flashback: log was empty
- gnome3.gnome-initial-setup: log was empty
- gnome3.gnome-panel: log was empty
- gnome3.gnome-session: log was empty
- (gnome3.gnome_session): log was empty
- gnome3.gnome-shell: log was empty
- (gnome3.gnome_shell): log was empty
- gnome3.gnome-terminal: log was empty
- (gnome3.gnome_terminal): log was empty
- gnome3.gnome-tweaks: log was empty
- (gnome3.gnome-tweak-tool): log was empty
- gnome3.gpaste: log was empty
- gnome3.mutter: log was empty
- pantheon.mutter: log was empty
- (gnome3.mutter334): log was empty
- gnome3.pomodoro: log was empty
- gnomeExtensions.easyScreenCast: log was empty
- gnomeExtensions.gsconnect: log was empty
- gnomeExtensions.night-theme-switcher: log was empty
- gnomeExtensions.system-monitor: log was empty
- kdev-php: log was empty
- kdev-python: log was empty
- kdevelop: log was empty
- kdevelop-unwrapped: log was empty
- libsForQt5.kde-cli-tools: log was empty
- (libsForQt515.kde-cli-tools: log was empty
- ,plasma5Packages.kde-cli-tools): log was empty
- libsForQt5.kdeplasma-addons: log was empty
- (libsForQt515.kdeplasma-addons: log was empty
- ,plasma5Packages.kdeplasma-addons): log was empty
- libsForQt5.khotkeys: log was empty
- (libsForQt515.khotkeys: log was empty
- ,plasma5Packages.khotkeys): log was empty
- libsForQt5.kmenuedit: log was empty
- (libsForQt515.kmenuedit: log was empty
- ,plasma5Packages.kmenuedit): log was empty
- libsForQt5.krohnkite: log was empty
- (libsForQt515.krohnkite: log was empty
- ,plasma5Packages.krohnkite): log was empty
- libsForQt5.kwin: log was empty
- (libsForQt515.kwin: log was empty
- ,plasma5Packages.kwin): log was empty
- libsForQt5.kwin-dynamic-workspaces: log was empty
- (libsForQt515.kwin-dynamic-workspaces: log was empty
- ,plasma5Packages.kwin-dynamic-workspaces): log was empty
- libsForQt5.kwin-tiling: log was empty
- (libsForQt515.kwin-tiling: log was empty
- ,plasma5Packages.kwin-tiling): log was empty
- libsForQt5.plasma-desktop: log was empty
- (libsForQt515.plasma-desktop: log was empty
- ,plasma5Packages.plasma-desktop): log was empty
- libsForQt5.plasma-disks: log was empty
- (libsForQt515.plasma-disks: log was empty
- ,plasma5Packages.plasma-disks): log was empty
- libsForQt5.plasma-workspace: log was empty
- (libsForQt515.plasma-workspace: log was empty
- ,plasma5Packages.plasma-workspace): log was empty
- libsForQt5.powerdevil: log was empty
- (libsForQt515.powerdevil: log was empty
- ,plasma5Packages.powerdevil): log was empty
- libsForQt5.systemsettings: log was empty
- (libsForQt515.systemsettings: log was empty
- ,plasma5Packages.systemsettings): log was empty
- monitor: log was empty
- pantheon.elementary-greeter: log was empty
- pantheon.elementary-gsettings-schemas: log was empty
- pantheon.elementary-session-settings: log was empty
- pantheon.gala: log was empty
- pantheon.switchboard-plug-pantheon-shell: log was empty
- pantheon.switchboard-with-plugs: log was empty
- pantheon.wingpanel: log was empty
- pantheon.wingpanel-applications-menu: log was empty
- pantheon.wingpanel-indicator-bluetooth: log was empty
- pantheon.wingpanel-indicator-datetime: log was empty
- pantheon.wingpanel-indicator-keyboard: log was empty
- pantheon.wingpanel-indicator-network: log was empty
- pantheon.wingpanel-indicator-nightlight: log was empty
- pantheon.wingpanel-indicator-notifications: log was empty
- pantheon.wingpanel-indicator-power: log was empty
- pantheon.wingpanel-indicator-session: log was empty
- pantheon.wingpanel-indicator-sound: log was empty
- pantheon.wingpanel-with-indicators: log was empty
- wacomtablet: log was empty
- weston: log was empty
- wio: log was empty
- xwayland: log https://termbin.com/ds94 <https://termbin.com/ds94>

2 packages built:

- egl-wayland
- wezterm
