From: "jodobear" <jodobear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Version mismatch of plasma download file vs its sha256 hash on downloads page
Date: Thu, 13 Jul 2023 12:55:47 +0000
Message-ID: <243269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243269
X-GitHub-Login: jodobear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
There seems to be a mismatch in version #s of the plasma download file vs its SHA256 hash.

### Steps To Reproduce
1. Check the download file name at [NixOS Plasma x86_64](https://channels.nixos.org/nixos-23.05/latest-nixos-plasma5-x86_64-linux.iso)
2. Check the [sha256sum](https://channels.nixos.org/nixos-23.05/latest-nixos-plasma5-x86_64-linux.iso.sha256) of the above download file both are different versions.

### Expected behavior
Both should be the same versions.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/243269
