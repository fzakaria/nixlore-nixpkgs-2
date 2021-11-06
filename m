From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] treewide: eliminate stdenv.lib usage
Date: Sat, 06 Nov 2021 16:22:27 +0000
Message-ID: <144897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144897
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was breaking evaluation on Hydra.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/144897
base-commit: ecb6c3515fa67049de9e4c2534c151f4538773c2
