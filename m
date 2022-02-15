From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Packaging request: webkitgtk_5_0
Date: Tue, 15 Feb 2022 21:21:38 +0000
Message-ID: <160219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160219
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**
there is already package `webkitgtk` and `webkitgtk_4_1`.
There is a new version `webkitgtk_5_0`, which is missing in nixpkgs. I think this comes with `gtk4`.
maybe having a look at the [arch-linux-build](https://github.com/archlinux/svntogit-packages/blob/packages/webkit2gtk-5.0/trunk/PKGBUILD) is helpfull.

ping to the gnome-team:
@hedning, @jtojnar, @dasj19, @maxeaubrey

**Metadata**

* homepage URL: https://webkitgtk.org/
* source URL: same as `webkitgtk`
* license: bsd2
* platforms: unix, linux, darwin

---
GitHub: https://github.com/NixOS/nixpkgs/issues/160219
