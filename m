From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: iPXE: enable for aarch64-linux (requires syslinux for aarch-linux as well)
Date: Tue, 08 Dec 2020 00:43:47 +0000
Message-ID: <106304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106304
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is sort of a package request - iPXE and syslinux are only built for `x86_64-linux` right now, I'd like it for `aarch64-linux` as well.

A first naive attempt results in an error building `syslinux`. I'll be working on this a bit and wanted to open this to track/coordinate.

cc: @samueldr (syslinux maintainer) @ehmry (iPXE maintainer)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/106304
