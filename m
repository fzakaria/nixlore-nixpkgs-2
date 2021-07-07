From: "slightknack" <slightknack@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Packaging Request: Buttercup Password Manager
Date: Wed, 07 Jul 2021 09:20:49 +0000
Message-ID: <129523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/129523
X-GitHub-Login: slightknack
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

From [their repo](https://github.com/buttercup/buttercup-desktop):
> _Buttercup is a free, open-source and cross-platform password manager, built on NodeJS with Typescript._

They currently provide an AppImage, but I'm having trouble getting it to run with `appimage-run`. I think packaging this separately (i.e. build from source) would be best, but I'm not sure how to proceed. I'm new to Nix and NixOS, so help wrt this issue is appreciated!

**Metadata**

* homepage URL: https://buttercup.pw
* source URL: https://github.com/buttercup/buttercup-desktop
* license: GPL3
* platforms: linux, darwin, windows

---
GitHub: https://github.com/NixOS/nixpkgs/issues/129523
