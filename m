From: "carlosneves0" <carlosneves0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Raspberry Pi 4B secondary monitor not working
Date: Fri, 04 Jun 2021 17:58:59 +0000
Message-ID: <125714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/125714
X-GitHub-Login: carlosneves0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

xserver + dmesg + udev -> no one logs anything as I plug/unplug the secondary HDMI cable; but the secondary monitor shows some gradient image.

## Technical details

 - system: `"aarch64-linux"`
 - host os: `Linux 5.10.17, NixOS, 21.11pre292520.540dccb2aea (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.11`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/125714
