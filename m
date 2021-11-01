From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] plasma5: 5.23.1 -> 5.23.2
Date: Mon, 01 Nov 2021 20:44:47 +0000
Message-ID: <144124.c956575762@nixpkgs.nixlore.dev>
In-Reply-To: <144124@nixpkgs.nixlore.dev>
References: <144124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144124#issuecomment-956575762
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 144124` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

110 packages marked as broken and skipped:

- libsForQt512.applet-window-buttons
- libsForQt512.bluedevil
- libsForQt512.breeze-grub
- libsForQt512.breeze-gtk
- libsForQt512.breeze-plymouth
- libsForQt512.breeze-qt5
- libsForQt512.discover
- libsForQt512.kactivitymanagerd
- libsForQt512.kde-cli-tools
- libsForQt512.kde-gtk-config
- libsForQt512.kde2-decoration
- libsForQt512.kdecoration
- libsForQt512.kdenlive
- libsForQt512.kdeplasma-addons
- libsForQt512.kgamma5
- libsForQt512.khotkeys
- libsForQt512.kinfocenter
- libsForQt512.kmenuedit
- libsForQt512.krohnkite
- libsForQt512.kscreen
- libsForQt512.kscreenlocker
- libsForQt512.ksshaskpass
- libsForQt512.ksystemstats
- libsForQt512.kwallet-pam
- libsForQt512.kwayland-integration
- libsForQt512.kwayland-server
- libsForQt512.kwin
- libsForQt512.kwin-dynamic-workspaces
- libsForQt512.kwin-tiling
- libsForQt512.kwrited
- libsForQt512.layer-shell-qt
- libsForQt512.libkscreen
- libsForQt512.libksysguard
- libsForQt512.milou
- libsForQt512.oxygen
- libsForQt512.parachute
- libsForQt512.plasma-browser-integration
- libsForQt512.plasma-desktop
- libsForQt512.plasma-disks
- libsForQt512.plasma-integration
- libsForQt512.plasma-nm
- libsForQt512.plasma-pa
- libsForQt512.plasma-sdk
- libsForQt512.plasma-systemmonitor
- libsForQt512.plasma-thunderbolt
- libsForQt512.plasma-vault
- libsForQt512.plasma-workspace
- libsForQt512.plasma-workspace-wallpapers
- libsForQt512.polkit-kde-agent
- libsForQt512.powerdevil
- libsForQt512.qqc2-breeze-style
- libsForQt512.sddm-kcm
- libsForQt512.spectacle
- libsForQt512.systemsettings
- libsForQt512.xdg-desktop-portal-kde
- libsForQt514.applet-window-buttons
- libsForQt514.bluedevil
- libsForQt514.breeze-grub
- libsForQt514.breeze-gtk
- libsForQt514.breeze-plymouth
- libsForQt514.breeze-qt5
- libsForQt514.discover
- libsForQt514.kactivitymanagerd
- libsForQt514.kde-cli-tools
- libsForQt514.kde-gtk-config
- libsForQt514.kde2-decoration
- libsForQt514.kdecoration
- libsForQt514.kdenlive
- libsForQt514.kdeplasma-addons
- libsForQt514.kgamma5
- libsForQt514.khotkeys
- libsForQt514.kinfocenter
- libsForQt514.kmenuedit
- libsForQt514.krohnkite
- libsForQt514.kscreen
- libsForQt514.kscreenlocker
- libsForQt514.ksshaskpass
- libsForQt514.ksystemstats
- libsForQt514.kwallet-pam
- libsForQt514.kwayland-integration
- libsForQt514.kwayland-server
- libsForQt514.kwin
- libsForQt514.kwin-dynamic-workspaces
- libsForQt514.kwin-tiling
- libsForQt514.kwrited
- libsForQt514.layer-shell-qt
- libsForQt514.libkscreen
- libsForQt514.libksysguard
- libsForQt514.milou
- libsForQt514.oxygen
- libsForQt514.parachute
- libsForQt514.plasma-browser-integration
- libsForQt514.plasma-desktop
- libsForQt514.plasma-disks
- libsForQt514.plasma-integration
- libsForQt514.plasma-nm
- libsForQt514.plasma-pa
- libsForQt514.plasma-sdk
- libsForQt514.plasma-systemmonitor
- libsForQt514.plasma-thunderbolt
- libsForQt514.plasma-vault
- libsForQt514.plasma-workspace
- libsForQt514.plasma-workspace-wallpapers
- libsForQt514.polkit-kde-agent
- libsForQt514.powerdevil
- libsForQt514.qqc2-breeze-style
- libsForQt514.sddm-kcm
- libsForQt514.spectacle
- libsForQt514.systemsettings
- libsForQt514.xdg-desktop-portal-kde

  3 packages failed to build and already failed to build on hydra master:

- index-fm: log was empty
- libsForQt5.applet-window-buttons: log was empty
- libsForQt5.plasma-vault: log was empty

  54 packages failed to build and are new build failures:

- kdev-php: log was empty
- kdev-python: log was empty
- kdevelop: log was empty
- kdevelop-unwrapped: log was empty
- (libsForQt515.applet-window-buttons: log was empty
- ,plasma5Packages.applet-window-buttons): log was empty
- libsForQt5.kde-cli-tools: log was empty
- (libsForQt515.kde-cli-tools: log was empty
- ,plasma5Packages.kde-cli-tools): log was empty
- libsForQt5.kdeplasma-addons: log was empty
- (libsForQt515.kdeplasma-addons: log was empty
- ,plasma5Packages.kdeplasma-addons): log was empty
- libsForQt5.khotkeys: log was empty
- (libsForQt515.khotkeys: log was empty
- ,plasma5Packages.khotkeys): log was empty
- libsForQt5.kinfocenter: log was empty
- (libsForQt515.kinfocenter: log was empty
- ,plasma5Packages.kinfocenter): log was empty
- libsForQt5.kmenuedit: log was empty
- (libsForQt515.kmenuedit: log was empty
- ,plasma5Packages.kmenuedit): log was empty
- libsForQt5.krohnkite: log was empty
- (libsForQt515.krohnkite: log was empty
- ,plasma5Packages.krohnkite): log was empty
- libsForQt5.kwin-dynamic-workspaces: log was empty
- (libsForQt515.kwin-dynamic-workspaces: log was empty
- ,plasma5Packages.kwin-dynamic-workspaces): log was empty
- libsForQt5.kwin-tiling: log was empty
- (libsForQt515.kwin-tiling: log was empty
- ,plasma5Packages.kwin-tiling): log was empty
- libsForQt5.parachute: log was empty
- (libsForQt515.parachute: log was empty
- ,plasma5Packages.parachute): log was empty
- libsForQt5.plasma-browser-integration: log was empty
- (libsForQt515.plasma-browser-integration: log was empty
- ,plasma5Packages.plasma-browser-integration): log was empty
- libsForQt5.plasma-desktop: log was empty
- (libsForQt515.plasma-desktop: log was empty
- ,plasma5Packages.plasma-desktop): log was empty
- libsForQt5.plasma-disks: log was empty
- (libsForQt515.plasma-disks: log was empty
- ,plasma5Packages.plasma-disks): log was empty
- (libsForQt515.plasma-vault: log was empty
- ,plasma5Packages.plasma-vault): log was empty
- libsForQt5.plasma-workspace: log was empty
- (libsForQt515.plasma-workspace: log was empty
- ,plasma5Packages.plasma-workspace): log was empty
- libsForQt5.powerdevil: log was empty
- (libsForQt515.powerdevil: log was empty
- ,plasma5Packages.powerdevil): log was empty
- libsForQt5.systemsettings: log was empty
- (libsForQt515.systemsettings: log was empty
- ,plasma5Packages.systemsettings): log was empty
- wacomtablet: log was empty

42 packages built:

- digikam
- haruna
- libsForQt5.bluedevil (libsForQt515.bluedevil ,plasma5Packages.bluedevil)
- libsForQt5.breeze-grub (libsForQt515.breeze-grub ,plasma5Packages.breeze-grub)
- libsForQt5.breeze-gtk (libsForQt515.breeze-gtk ,plasma5Packages.breeze-gtk)
- libsForQt5.breeze-plymouth (libsForQt515.breeze-plymouth ,plasma5Packages.breeze-plymouth)
- libsForQt5.breeze-qt5 (libsForQt515.breeze-qt5 ,plasma5Packages.breeze-qt5)
- libsForQt5.discover (libsForQt515.discover ,plasma5Packages.discover)
- libsForQt5.kactivitymanagerd (libsForQt515.kactivitymanagerd ,plasma5Packages.kactivitymanagerd)
- libsForQt5.kde-gtk-config (libsForQt515.kde-gtk-config ,plasma5Packages.kde-gtk-config)
- libsForQt5.kde2-decoration (libsForQt515.kde2-decoration ,plasma5Packages.kde2-decoration)
- libsForQt5.kdecoration (libsForQt515.kdecoration ,plasma5Packages.kdecoration)
- libsForQt5.kdenlive (libsForQt515.kdenlive ,plasma5Packages.kdenlive)
- libsForQt5.kgamma5 (libsForQt515.kgamma5 ,plasma5Packages.kgamma5)
- libsForQt5.kscreen (libsForQt515.kscreen ,plasma5Packages.kscreen)
- libsForQt5.kscreenlocker (libsForQt515.kscreenlocker ,plasma5Packages.kscreenlocker)
- libsForQt5.ksshaskpass (libsForQt515.ksshaskpass ,plasma5Packages.ksshaskpass)
- libsForQt5.ksystemstats (libsForQt515.ksystemstats ,plasma5Packages.ksystemstats)
- libsForQt5.kwallet-pam (libsForQt515.kwallet-pam ,plasma5Packages.kwallet-pam)
- libsForQt5.kwayland-integration (libsForQt515.kwayland-integration ,plasma5Packages.kwayland-integration)
- libsForQt5.kwayland-server (libsForQt515.kwayland-server ,plasma5Packages.kwayland-server)
- libsForQt5.kwin (libsForQt515.kwin ,plasma5Packages.kwin)
- libsForQt5.kwrited (libsForQt515.kwrited ,plasma5Packages.kwrited)
- libsForQt5.layer-shell-qt (libsForQt515.layer-shell-qt ,plasma5Packages.layer-shell-qt)
- libsForQt5.libkscreen (libsForQt515.libkscreen ,plasma5Packages.libkscreen)
- libsForQt5.libksysguard (libsForQt515.libksysguard ,plasma5Packages.libksysguard)
- libsForQt5.milou (libsForQt515.milou ,plasma5Packages.milou)
- libsForQt5.oxygen (libsForQt515.oxygen ,plasma5Packages.oxygen)
- libsForQt5.plasma-integration (libsForQt515.plasma-integration ,plasma5Packages.plasma-integration)
- libsForQt5.plasma-nm (libsForQt515.plasma-nm ,plasma5Packages.plasma-nm)
- libsForQt5.plasma-pa (libsForQt515.plasma-pa ,plasma5Packages.plasma-pa)
- libsForQt5.plasma-sdk (libsForQt515.plasma-sdk ,plasma5Packages.plasma-sdk)
- libsForQt5.plasma-systemmonitor (libsForQt515.plasma-systemmonitor ,plasma5Packages.plasma-systemmonitor)
- libsForQt5.plasma-thunderbolt (libsForQt515.plasma-thunderbolt ,plasma5Packages.plasma-thunderbolt)
- libsForQt5.plasma-workspace-wallpapers (libsForQt515.plasma-workspace-wallpapers ,plasma5Packages.plasma-workspace-wallpapers)
- libsForQt5.polkit-kde-agent (libsForQt515.polkit-kde-agent ,plasma5Packages.polkit-kde-agent)
- libsForQt5.qqc2-breeze-style (libsForQt515.qqc2-breeze-style ,plasma5Packages.qqc2-breeze-style)
- libsForQt5.sddm-kcm (libsForQt515.sddm-kcm ,plasma5Packages.sddm-kcm)
- libsForQt5.spectacle (libsForQt515.spectacle ,plasma5Packages.spectacle)
- libsForQt5.xdg-desktop-portal-kde (libsForQt515.xdg-desktop-portal-kde ,plasma5Packages.xdg-desktop-portal-kde)
- lxqt.lxqt-config
- plasma-applet-volumewin7mixer

----

plasma workspace and plasma vault fails to build because a patch no longer applies. I think this is causing most of the build failures here.
