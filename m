From: "LiamKearn" <LiamKearn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: system76-firmware doesn't detect systemd's autofs EFI mount
Date: Mon, 10 Jul 2023 12:57:00 +0000
Message-ID: <242642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/242642
X-GitHub-Login: LiamKearn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In 23.05 There is version 1.0.50 of system76-firmware which doesn't detect the automatically setup bootloader as described here: https://github.com/pop-os/system76-firmware/pull/85.

I can't workout how to patch this myself yet.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/242642
