From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] Update pkgs/applications/misc/imaginer/default.nix
Date: Fri, 12 May 2023 14:10:50 +0000
Message-ID: <231479.patch.c2f4bc9bb6ea@nixpkgs.nixlore.dev>
In-Reply-To: <231479@nixpkgs.nixlore.dev>
References: <231479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231479/commits/c2f4bc9bb6ea3c9494dcfd783f60ca0ba61de089
X-GitHub-Login: 0xMRTT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/imaginer/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/imaginer/default.nix b/pkgs/applications/misc/imaginer/default.nix
index f1ae49aeacfc..a2baf28d896c 100644
--- a/pkgs/applications/misc/imaginer/default.nix
+++ b/pkgs/applications/misc/imaginer/default.nix
@@ -24,7 +24,7 @@ python3Packages.buildPythonApplication rec {
     owner = "ImaginerApp";
     repo = "Imaginer";
     rev = "v${version}";
-    hash = "sha256-041liw80q824mgfgh4zsz41kssz13apxkxyhipdg89hyx6k8gl5p=";
+    hash = "sha256-t9CHpukeJvTajdD32a8a4Ws9A/n6E/jcq0QgDBCPNBA=";
   };
 
   format = "other";
