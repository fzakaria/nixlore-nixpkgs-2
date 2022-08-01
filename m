From: "Sepero" <Sepero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Make nixos-generate-config default to /mnt
Date: Mon, 01 Aug 2022 06:46:39 +0000
Message-ID: <184469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/184469
X-GitHub-Login: Sepero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/installer/tools/nixos-generate-config.pl

When installing a new system, `nixos-install` defaults to the dir /mnt

I am requesting to make `nixos-generate-config` match the installer behavior of defaulting to the dir /mnt

---
GitHub: https://github.com/NixOS/nixpkgs/issues/184469
