From: "benwbooth" <benwbooth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: keyd: A key remapping daemon for linux.
Date: Sat, 11 Jun 2022 15:25:42 +0000
Message-ID: <177301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177301
X-GitHub-Login: benwbooth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

Linux lacks a good key remapping solution. In order to achieve satisfactory results a medley of tools need to be employed (e.g xcape, xmodmap) with the end result often being tethered to a specified environment (X11). keyd attempts to solve this problem by providing a flexible system wide daemon which remaps keys using kernel level input primitives (evdev, uinput).


**Metadata**

* homepage URL: https://github.com/rvaiya/keyd
* source URL:https://github.com/rvaiya/keyd
* license: mit
* platforms: linux

---
GitHub: https://github.com/NixOS/nixpkgs/issues/177301
