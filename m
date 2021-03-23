From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plasma-workspace: fix path to qdbus
Date: Tue, 23 Mar 2021 08:44:05 +0000
Message-ID: <117324.c804724209@nixpkgs.nixlore.dev>
In-Reply-To: <117324@nixpkgs.nixlore.dev>
References: <117324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117324#issuecomment-804724209
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 117324` at f9fa63a8 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  30 packages marked as broken and skipped:

- libsForQt512.kde-cli-tools
- libsForQt512.kdeplasma-addons
- libsForQt512.khotkeys
- libsForQt512.kinfocenter
- libsForQt512.kmenuedit
- libsForQt512.krohnkite
- libsForQt512.kwin-dynamic-workspaces
- libsForQt512.kwin-tiling
- libsForQt512.parachute
- libsForQt512.plasma-browser-integration
- ...

  3 packages skipped due to time constraints:

- kdev-php
- kdev-python
- kdevelop-unwrapped

  16 packages built successfully:

- libsForQt5.kde-cli-tools (libsForQt515.kde-cli-tools ,plasma5Packages.kde-cli-tools)
- libsForQt5.kdeplasma-addons (libsForQt515.kdeplasma-addons ,plasma5Packages.kdeplasma-addons)
- libsForQt5.khotkeys (libsForQt515.khotkeys ,plasma5Packages.khotkeys)
- libsForQt5.kinfocenter (libsForQt515.kinfocenter ,plasma5Packages.kinfocenter)
- libsForQt5.kmenuedit (libsForQt515.kmenuedit ,plasma5Packages.kmenuedit)
- libsForQt5.krohnkite (libsForQt515.krohnkite ,plasma5Packages.krohnkite)
- libsForQt5.kwin-dynamic-workspaces (libsForQt515.kwin-dynamic-workspaces ,plasma5Packages.kwin-dynamic-workspaces)
- libsForQt5.kwin-tiling (libsForQt515.kwin-tiling ,plasma5Packages.kwin-tiling)
- libsForQt5.parachute (libsForQt515.parachute ,plasma5Packages.parachute)
- libsForQt5.plasma-browser-integration (libsForQt515.plasma-browser-integration ,plasma5Packages.plasma-browser-integration)
- libsForQt5.plasma-desktop (libsForQt515.plasma-desktop ,plasma5Packages.plasma-desktop)
- libsForQt5.plasma-disks (libsForQt515.plasma-disks ,plasma5Packages.plasma-disks)
- libsForQt5.plasma-workspace (libsForQt515.plasma-workspace ,plasma5Packages.plasma-workspace)
- libsForQt5.powerdevil (libsForQt515.powerdevil ,plasma5Packages.powerdevil)
- libsForQt5.systemsettings (libsForQt515.systemsettings ,plasma5Packages.systemsettings)
- wacomtablet

--------

Result of `nixpkgs-review pr 117324` at f9fa63a8 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  30 packages marked as broken and skipped:

- libsForQt512.kde-cli-tools
- libsForQt512.kdeplasma-addons
- libsForQt512.khotkeys
- libsForQt512.kinfocenter
- libsForQt512.kmenuedit
- libsForQt512.krohnkite
- libsForQt512.kwin-dynamic-workspaces
- libsForQt512.kwin-tiling
- libsForQt512.parachute
- libsForQt512.plasma-browser-integration
- ...

  7 packages skipped due to time constraints:

- kdev-php
- kdev-python
- kdevelop
- kdevelop-unwrapped
- libsForQt5.kdeplasma-addons (libsForQt515.kdeplasma-addons ,plasma5Packages.kdeplasma-addons)
- libsForQt5.kinfocenter (libsForQt515.kinfocenter ,plasma5Packages.kinfocenter)
- libsForQt5.plasma-desktop (libsForQt515.plasma-desktop ,plasma5Packages.plasma-desktop)

  13 packages built successfully:

- libsForQt5.kde-cli-tools (libsForQt515.kde-cli-tools ,plasma5Packages.kde-cli-tools)
- libsForQt5.khotkeys (libsForQt515.khotkeys ,plasma5Packages.khotkeys)
- libsForQt5.kmenuedit (libsForQt515.kmenuedit ,plasma5Packages.kmenuedit)
- libsForQt5.krohnkite (libsForQt515.krohnkite ,plasma5Packages.krohnkite)
- libsForQt5.kwin-dynamic-workspaces (libsForQt515.kwin-dynamic-workspaces ,plasma5Packages.kwin-dynamic-workspaces)
- libsForQt5.kwin-tiling (libsForQt515.kwin-tiling ,plasma5Packages.kwin-tiling)
- libsForQt5.parachute (libsForQt515.parachute ,plasma5Packages.parachute)
- libsForQt5.plasma-browser-integration (libsForQt515.plasma-browser-integration ,plasma5Packages.plasma-browser-integration)
- libsForQt5.plasma-disks (libsForQt515.plasma-disks ,plasma5Packages.plasma-disks)
- libsForQt5.plasma-workspace (libsForQt515.plasma-workspace ,plasma5Packages.plasma-workspace)
- libsForQt5.powerdevil (libsForQt515.powerdevil ,plasma5Packages.powerdevil)
- libsForQt5.systemsettings (libsForQt515.systemsettings ,plasma5Packages.systemsettings)
- wacomtablet
