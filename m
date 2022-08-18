From: "Have a good time" <i@niconiconi.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] cataclysm-dda-git: 2022-08-19 -> 2022-08-20
Date: Thu, 18 Aug 2022 02:55:26 +0000
Message-ID: <187209.patch.b33dc7c92bd7@nixpkgs.nixlore.dev>
In-Reply-To: <187209@nixpkgs.nixlore.dev>
References: <187209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187209/commits/b33dc7c92bd7c7194cfdce35e37a06c4ad9bbfcc
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/cataclysm-dda/git.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/games/cataclysm-dda/git.nix b/pkgs/games/cataclysm-dda/git.nix
index 6ad8b0a07e08..21a7c66dbbac 100644
--- a/pkgs/games/cataclysm-dda/git.nix
+++ b/pkgs/games/cataclysm-dda/git.nix
@@ -2,9 +2,9 @@
 , tiles ? true, Cocoa
 , debug ? false
 , useXdgDir ? false
-, version ? "2022-08-19"
-, rev ? "725e825d6f77d7d8cd70b9be39a5e67d5186969d"
-, sha256 ? "sha256-h+swzUuxP7xz0iYTD2mRNgxZp47fVJ1zHiqLWOlc9Z0="
+, version ? "2022-08-20"
+, rev ? "f65b2bc4c6dea24bd9a993b8df146e5698e7e36f"
+, sha256 ? "sha256-00Tp9OmsM39PYwAJXKKRS9zmn7KsGQ9s1eVmEqghkpw="
 }:
 
 let
