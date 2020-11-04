From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Move installer tools to pkgs
Date: Wed, 04 Nov 2020 10:25:51 +0000
Message-ID: <102744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102744
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Currently the installer tools are directly in [the nixos tree](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/installer/tools/tools.nix).
This is annoying when trying to override a package or pin it from another channel.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/102744
