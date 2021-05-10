From: "S-NA" <S-NA@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/install-grub: add classes to NixOS entry
Date: Mon, 10 May 2021 20:18:48 +0000
Message-ID: <122481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122481
X-GitHub-Login: S-NA
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
This is needed for theming the NixOS menuentry icon.

###### Things done
Succeeds on a `nixos-rebuild` no idea how it affects GRUB1, but works fine for GRUB2.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/122481
base-commit: bf92d0ec3794fcfb8b23bbeb5dd9bf50fbf97bc4
