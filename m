From: "cerulis64" <cerulis64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Clevis needs options for initrd
Date: Mon, 03 May 2021 23:44:46 +0000
Message-ID: <121636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121636
X-GitHub-Login: cerulis64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**
From README.md:
> Clevis is a pluggable framework for automated decryption. It can be used to provide automated decryption of data or even automated unlocking of LUKS volumes.

Although there is a `clevis` package, it would be preferable to have an option to add it to the initrd for automated decryption of LUKS volumes before mounting the root.

**Metadata**

* homepage URL: [https://github.com/latchset/clevis](https://github.com/latchset/clevis)
* source URL: [https://github.com/latchset/clevis](https://github.com/latchset/clevis)
* license: gpl3
* platforms: linux

---
GitHub: https://github.com/NixOS/nixpkgs/issues/121636
