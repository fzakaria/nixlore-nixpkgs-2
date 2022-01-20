From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/applications/science/biology/sambamba/default.nix
Date: Thu, 20 Jan 2022 23:32:01 +0000
Message-ID: <155972.patch.cc88016245a3@nixpkgs.nixlore.dev>
In-Reply-To: <155972@nixpkgs.nixlore.dev>
References: <155972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155972/commits/cc88016245a32bcef0a7b359e2d4809de6c0666b
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/biology/sambamba/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/science/biology/sambamba/default.nix b/pkgs/applications/science/biology/sambamba/default.nix
index d0047de66770..36e950a18121 100644
--- a/pkgs/applications/science/biology/sambamba/default.nix
+++ b/pkgs/applications/science/biology/sambamba/default.nix
@@ -1,7 +1,6 @@
 { lib
 , stdenv
 , fetchFromGitHub
-, fetchpatch
 , python3
 , which
 , ldc
