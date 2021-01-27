From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kernelPatches.export_kernel_fpu_functions doesn't apply on 5.10.11
Date: Wed, 27 Jan 2021 19:46:17 +0000
Message-ID: <110956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/110956
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

As of https://github.com/gregkh/linux/commit/f5ee8afc19711e1dd7bacae23712e224c1b22ba4, the patch doesn't apply anymore.

Do we still need it? How can one reproduce (and obvserve) the issue its supposed to fix?

cc @Mic92 @NeQuissimus

---
GitHub: https://github.com/NixOS/nixpkgs/issues/110956
