From: "D Anzorge" <d.anzorge@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] cataclysm-dda-git: 2022-08-20 -> 2023-03-02
Date: Thu, 02 Mar 2023 23:27:04 +0000
Message-ID: <219260.patch.9a25ab57a509@nixpkgs.nixlore.dev>
In-Reply-To: <219260@nixpkgs.nixlore.dev>
References: <219260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219260/commits/9a25ab57a509c5051a54454b95421294958da3c3
X-GitHub-Login: DeeUnderscore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/cataclysm-dda/git.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/games/cataclysm-dda/git.nix b/pkgs/games/cataclysm-dda/git.nix
index c7090838b862..6c8e24b43ca4 100644
--- a/pkgs/games/cataclysm-dda/git.nix
+++ b/pkgs/games/cataclysm-dda/git.nix
@@ -2,9 +2,9 @@
 , tiles ? true, Cocoa
 , debug ? false
 , useXdgDir ? false
-, version ? "2022-08-20"
-, rev ? "f65b2bc4c6dea24bd9a993b8df146e5698e7e36f"
-, sha256 ? "sha256-00Tp9OmsM39PYwAJXKKRS9zmn7KsGQ9s1eVmEqghkpw="
+, version ? "2023-03-02"
+, rev ? "fd6c68cc908666a4ca47e8809309f49bd4bc74c6"
+, sha256 ? "sha256-hYd5AXrsN5Y5ZqCEUAuI0Bq/Kh64CCfuZDNahxAcerA="
 }:
 
 let
