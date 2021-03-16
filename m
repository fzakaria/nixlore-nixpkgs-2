From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kwin: Unwrap executable name for desktop file search
Date: Tue, 16 Mar 2021 20:49:13 +0000
Message-ID: <116549.c800594540@nixpkgs.nixlore.dev>
In-Reply-To: <116549@nixpkgs.nixlore.dev>
References: <116549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116549#issuecomment-800594540
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 116549` at e583c2a0 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  30 packages marked as broken and skipped:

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
- ...

  5 packages skipped due to time constraints:

- kdev-php
- kdev-python
- kdevelop-unwrapped
- libsForQt5.kdeplasma-addons (libsForQt515.kdeplasma-addons ,plasma5Packages.kdeplasma-addons)
- libsForQt5.plasma-desktop (libsForQt515.plasma-desktop ,plasma5Packages.plasma-desktop)

  14 packages built successfully:

- libsForQt5.kde-cli-tools <https://gist.github.com/eea8f7710d7183ebb6548e7814f906cd> (libsForQt515.kde-cli-tools ,plasma5Packages.kde-cli-tools)
- libsForQt5.khotkeys <https://gist.github.com/8c9f13147b693b2a570c29271008bdaf> (libsForQt515.khotkeys ,plasma5Packages.khotkeys)
- libsForQt5.kinfocenter <https://gist.github.com/80d57e1eeb5b3094024f53c22e4e36aa> (libsForQt515.kinfocenter ,plasma5Packages.kinfocenter)
- libsForQt5.kmenuedit <https://gist.github.com/fc8dc1c9a70be5883ab5bbc47ec1f490> (libsForQt515.kmenuedit ,plasma5Packages.kmenuedit)
- libsForQt5.krohnkite <https://gist.github.com/85554436b94090aac4c1feac4bf41f45> (libsForQt515.krohnkite ,plasma5Packages.krohnkite)
- libsForQt5.kwin <https://gist.github.com/0ce18263045bbf949e4308f60ca29f6d> (libsForQt515.kwin ,plasma5Packages.kwin)
- libsForQt5.kwin-dynamic-workspaces <https://gist.github.com/010f3c01e2d16cbfbf521f98a7f2aa33> (libsForQt515.kwin-dynamic-workspaces ,plasma5Packages.kwin-dynamic-workspaces)
- libsForQt5.kwin-tiling <https://gist.github.com/398e87a284c0aae9e2de7cf1ab6d1fe8> (libsForQt515.kwin-tiling ,plasma5Packages.kwin-tiling)
- libsForQt5.parachute <https://gist.github.com/c8ff6a7681bb39a406aa7b857bb1e818> (libsForQt515.parachute ,plasma5Packages.parachute)
- libsForQt5.plasma-disks <https://gist.github.com/f1d254b41e691e6e56ece066aa1da395> (libsForQt515.plasma-disks ,plasma5Packages.plasma-disks)
- libsForQt5.plasma-workspace <https://gist.github.com/7aa4e21aa68160765215d4eacf981add> (libsForQt515.plasma-workspace ,plasma5Packages.plasma-workspace)
- libsForQt5.powerdevil <https://gist.github.com/ae88cb9d3369c9d854094fc681a1fa65> (libsForQt515.powerdevil ,plasma5Packages.powerdevil)
- libsForQt5.systemsettings <https://gist.github.com/9a6761b870a39a403076b63c96288a09> (libsForQt515.systemsettings ,plasma5Packages.systemsettings)
- wacomtablet <https://gist.github.com/0a355a57e0037274c225c6e44f418bcb>

--------

Result of `nixpkgs-review pr 116549` at e583c2a0 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  30 packages marked as broken and skipped:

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
- ...

  6 packages skipped due to time constraints:

- kdev-php
- kdev-python
- kdevelop
- kdevelop-unwrapped
- libsForQt5.kdeplasma-addons (libsForQt515.kdeplasma-addons ,plasma5Packages.kdeplasma-addons)
- libsForQt5.plasma-desktop (libsForQt515.plasma-desktop ,plasma5Packages.plasma-desktop)

  14 packages built successfully:

- libsForQt5.kde-cli-tools <https://gist.github.com/85e29d6497f491f05c931eabda3b2bfa> (libsForQt515.kde-cli-tools ,plasma5Packages.kde-cli-tools)
- libsForQt5.khotkeys <https://gist.github.com/8c86fe829776947aab1cddb45456a2df> (libsForQt515.khotkeys ,plasma5Packages.khotkeys)
- libsForQt5.kinfocenter <https://gist.github.com/27fd78a0296b154bf7a15ae05bf2f1b1> (libsForQt515.kinfocenter ,plasma5Packages.kinfocenter)
- libsForQt5.kmenuedit <https://gist.github.com/142138e4269929020e7654597268980a> (libsForQt515.kmenuedit ,plasma5Packages.kmenuedit)
- libsForQt5.krohnkite <https://gist.github.com/33fe6136651c6d695db5de005addcc80> (libsForQt515.krohnkite ,plasma5Packages.krohnkite)
- libsForQt5.kwin <https://gist.github.com/1d19d347146f3d0b08aba2a34aaf2165> (libsForQt515.kwin ,plasma5Packages.kwin)
- libsForQt5.kwin-dynamic-workspaces <https://gist.github.com/2b9aa346a3ce721ce8edc12627b946ec> (libsForQt515.kwin-dynamic-workspaces ,plasma5Packages.kwin-dynamic-workspaces)
- libsForQt5.kwin-tiling <https://gist.github.com/d720b39e85fc7ba72a03b48e54d92544> (libsForQt515.kwin-tiling ,plasma5Packages.kwin-tiling)
- libsForQt5.parachute <https://gist.github.com/e27691ce8766fc5a20dc9f08789e9586> (libsForQt515.parachute ,plasma5Packages.parachute)
- libsForQt5.plasma-disks <https://gist.github.com/66b92abd54fefc09f90bb081681c8379> (libsForQt515.plasma-disks ,plasma5Packages.plasma-disks)
- libsForQt5.plasma-workspace <https://gist.github.com/588e4828777d2b890a74696c48412a04> (libsForQt515.plasma-workspace ,plasma5Packages.plasma-workspace)
- libsForQt5.powerdevil <https://gist.github.com/daac01d70fd829e4b9b12d4e7d0b830b> (libsForQt515.powerdevil ,plasma5Packages.powerdevil)
- libsForQt5.systemsettings <https://gist.github.com/7adabc77f9ee12b348ddcb0ca744f31e> (libsForQt515.systemsettings ,plasma5Packages.systemsettings)
- wacomtablet <https://gist.github.com/eff4d5d23221a470a1d9f372f2cf3622>
