From: "fogti" <fogti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: packaging request: chromium-bsu (arcade game)
Date: Thu, 11 Mar 2021 22:05:41 +0000
Message-ID: <115993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115993
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**
> Chromium B.S.U. is a fast paced, arcade-style, top-scrolling space shooter.

This package is available in the Gentoo package repository: https://packages.gentoo.org/packages/games-action/chromium-bsu; [ebuild](https://gitweb.gentoo.org/repo/gentoo.git/tree/games-action/chromium-bsu/chromium-bsu-0.9.15.1-r1.ebuild) (the ebuild isn't for the latest released version, tho)

**Metadata**

* `pname = "chromium-bsu"`
* homepage URL: http://chromium-bsu.sourceforge.net/
* source URL: `mirror://sourceforge/${pname}/${pname}-${version}.tar.gz`
  gentoo url, nixos has an equivalent to the sourceforge mirrors, but I don't know how to translate it.
  see also: http://sf.net/projects/chromium-bsu/files
* license: (according to gentoo) `Clarified-Artistic`, (according to project homepage) [The "Artistic License"](http://chromium-bsu.sourceforge.net/LICENSE)
* platforms: unix. requires OpenGL

---
GitHub: https://github.com/NixOS/nixpkgs/issues/115993
