From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cleanup Adobe Flash Player plugin support in Nixpkgs
Date: Sat, 23 Jan 2021 05:36:35 +0000
Message-ID: <110314.c765871445@nixpkgs.nixlore.dev>
In-Reply-To: <110314@nixpkgs.nixlore.dev>
References: <110314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/110314#issuecomment-765871445
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Related packages:

- `pkgs/applications/networking/browsers/mozilla-plugins/flashplayer/`
- `pkgs/applications/networking/browsers/chromium/plugins.nix`
- `pkgs/os-specific/linux/hal-flash`
- `pkgs/applications/networking/browsers/firefox/wrapper.nix`
- `pkgs/applications/networking/browsers/chromium/default.nix`
- `pkgs/development/libraries/qt-5/modules/qtwebkit.nix` (`flashplayerFix`)
- `pkgs/development/libraries/qt-4.x/4.8/default.nix` (`flashplayerFix`)

Related documents:

- `doc/using/configuration.xml`
- `nixos/doc/manual/configuration/customizing-packages.xml`
