From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Remove apple-music-electron
Date: Thu, 29 Sep 2022 22:13:05 +0000
Message-ID: <193593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/193593
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

It is EOL.

This seem to be not needed anymore as well.

https://github.com/NixOS/nixpkgs/blob/77ea361da585bfd729735ef83768e3fe30d39168/pkgs/build-support/appimage/default.nix#L200

cc maintainer @IvarWithoutBones

Use https://github.com/ciderapp/Cider instead.

### Steps to reproduce

https://github.com/ciderapp/Apple-Music-Electron

---
GitHub: https://github.com/NixOS/nixpkgs/issues/193593
