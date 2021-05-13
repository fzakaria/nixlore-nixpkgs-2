From: "pirate" <pirate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: New Package Request: ArchiveBox
Date: Thu, 13 May 2021 03:50:59 +0000
Message-ID: <122793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/122793
X-GitHub-Login: pirate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

ArchiveBox is a self-hosted internet archiving solution that lets you save sites offline.

**Metadata**

- homepage URL: https://archivebox.io
- source URL: https://github.com/ArchiveBox/ArchiveBox
- license: MIT
- platforms: [Ubuntu/Debian](https://github.com/ArchiveBox/debian-archivebox), [Arch](https://aur.archlinux.org/packages/archivebox/), [FreeBSD](https://github.com/ArchiveBox/ArchiveBox/blob/dev/bin/setup.sh), [macOS](https://github.com/ArchiveBox/homebrew-archivebox), [Windows](https://archivebox.io/#quickstart) (WSL/WSL2/Docker only)

**Dependencies**

- `python` >= 3.7
- `django` >=3.1,<3.2
- `node` >= 12
- `chromium` / `chrome` >= 70
- `wget` >= 1.2
- `curl` >= 7.3
- `youtube-dl`
- `git`

For more info, see: https://github.com/ArchiveBox/ArchiveBox#dependencies and https://github.com/ArchiveBox/ArchiveBox/wiki/Install#1-install-dependencies

**Context**

I'm the maintainer of ArchiveBox, but I'm a NixOS n00b so I don't feel qualified to package it for Nix, but I'd be happy to help anyone that wants to.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/122793
