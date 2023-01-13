From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gnat10, gnat9, gnat6: drop the packages
Date: Fri, 13 Jan 2023 17:39:53 +0000
Message-ID: <210564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210564
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They haven't succeeded for half a year and people don't seem to miss them, so let's reduce the clutter on Hydra, etc. https://hydra.nixos.org/job/nixpkgs/trunk/gnat10.x86_64-linux/all

(the usual checklist doesn't really apply here)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/210564
base-commit: befc83905c965adfd33e5cae49acb0351f6e0404
