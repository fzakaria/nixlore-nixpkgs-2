From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "nixos/qemu-vm: fix diskless VMs"
Date: Sat, 06 May 2023 19:42:42 +0000
Message-ID: <230386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230386
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#228047

Simple way of unblocking the channel, until some (better) solution is known.
https://hydra.nixos.org/eval/1794619#tabs-now-fail

---
GitHub: https://github.com/NixOS/nixpkgs/pull/230386
base-commit: 558aba32b5349f1165541cf0d9c8858afee7c631
