From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Remove direct push detection GitHub action
Date: Mon, 14 Aug 2023 16:11:15 +0000
Message-ID: <249151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249151
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We are trying out not allowing direct pushes anymore, so this is not necessary anymore, unless we later revert it again (unlikely): https://github.com/NixOS/nixpkgs/issues/249117

We can also close the associated issues https://github.com/NixOS/nixpkgs/issues/118661 and https://github.com/NixOS/nixpkgs/issues/240314

---
GitHub: https://github.com/NixOS/nixpkgs/pull/249151
base-commit: 300da0a691403072b6620f9b3985a83eff76d7b8
