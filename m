From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gnome ISO: limit exceeded
Date: Wed, 13 Oct 2021 15:06:39 +0000
Message-ID: <141521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141521
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hydra.nixos.org has limitation to 2G for the output size (uncompressed NAR), and currently the final gnome ISO is around 2.1G and therefore rejected: https://hydra.nixos.org/build/155865594

@NixOS/gnome

---
GitHub: https://github.com/NixOS/nixpkgs/issues/141521
