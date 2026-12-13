From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hifile: 0.9.21.1 -> 0.9.22.0
Date: Sun, 13 Dec 2026 15:07:22 +0000
Message-ID: <601888.patch.75c238274391@nixpkgs.nixlore.dev>
In-Reply-To: <601888@nixpkgs.nixlore.dev>
References: <601888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601888/commits/75c23827439132cc4d8e2a57f52d79fc264e7b98
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3e2770e509ac43af79f4a202554297f0fa749683)
---
 pkgs/by-name/hi/hifile/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/hi/hifile/package.nix b/pkgs/by-name/hi/hifile/package.nix
index 36f7bb65227b..a3d8bd29b8a3 100644
--- a/pkgs/by-name/hi/hifile/package.nix
+++ b/pkgs/by-name/hi/hifile/package.nix
@@ -2,8 +2,8 @@
   lib,
   appimageTools,
   fetchurl,
-  version ? "0.9.21.1",
-  hash ? "sha256-aaQ/cmeXNZra9Qhq0rotX6nv9vDQ6xtgP3w95Ln6uxs=",
+  version ? "0.9.22.0",
+  hash ? "sha256-hQLyYRY3czwGBRszRsYuueOZfCd6j7PinYlbXQRb0Ho=",
 }:
 
 let
