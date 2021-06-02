From: "lunik1" <lunik1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: add terminfo output to foot
Date: Wed, 02 Jun 2021 15:13:07 +0000
Message-ID: <125390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/125390
X-GitHub-Login: lunik1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**
The `foot` terminal is already packaged in nixpkgs. As foot uses its own terminfo, this terminfo is needed on any remote servers you connect to using foot. It would be useful to have this terminfo packaged as its own output as with other terminals: alacritty, kitty, rxvt-unicode to name a few.

ping foot maintainer @sternenseemann for feedback 

**Metadata**

* homepage URL: https://codeberg.org/dnkl/foot
* source URL: https://codeberg.org/dnkl/foot
* license: mit
* platforms: linux

---
GitHub: https://github.com/NixOS/nixpkgs/issues/125390
