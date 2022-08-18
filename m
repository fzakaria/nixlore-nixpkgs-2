From: "Have a good time" <i@niconiconi.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] cataclysm-dda-git: 2022-08-18 -> 2022-08-19
Date: Thu, 18 Aug 2022 02:55:24 +0000
Message-ID: <187209.patch.d998a28ab78c@nixpkgs.nixlore.dev>
In-Reply-To: <187209@nixpkgs.nixlore.dev>
References: <187209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187209/commits/d998a28ab78c3855f5e5054c070c8dabb5415703
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/cataclysm-dda/git.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/games/cataclysm-dda/git.nix b/pkgs/games/cataclysm-dda/git.nix
index 46ffb237e70b..3c791cba3f53 100644
--- a/pkgs/games/cataclysm-dda/git.nix
+++ b/pkgs/games/cataclysm-dda/git.nix
@@ -2,9 +2,9 @@
 , tiles ? true, Cocoa
 , debug ? false
 , useXdgDir ? false
-, version ? "2022-08-18"
-, rev ? "657d58288a2b83521d2af126f6bf211cff143976"
-, sha256 ? "sha256-ueulWT8pHQaEOEmTTQ/13Z4hUAtaxY0gHK5IBPw8QKA="
+, version ? "2022-08-19"
+, rev ? "725e825d6f77d7d8cd70b9be39a5e67d5186969d"
+, sha256 ? "sha256-h+swzUuxP7xz0iYTD2mRNgxZp47fVJ1zHiqLWOlc9Z0="
 }:
 
 let
