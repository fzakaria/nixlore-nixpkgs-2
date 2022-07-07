From: "Roosemberth Palacios" <roosemberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/24] Add myself as maintainer for git-annex
Date: Thu, 07 Jul 2022 12:21:34 +0000
Message-ID: <180512.patch.9b702d627041@nixpkgs.nixlore.dev>
In-Reply-To: <180512@nixpkgs.nixlore.dev>
References: <180512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180512/commits/9b702d6270418c9d00701a55c6ec98e45f15bda8
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-hackage2nix/main.yaml         | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
index 0541d42d9ee1..c10397ec1dd0 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
@@ -348,6 +348,8 @@ package-maintainers:
     - hercules-ci-cnix-store
     - inline-c
     - inline-c-cpp
+  roosemberth:
+    - git-annex
   rvl:
     - taffybar
     - arbtt
