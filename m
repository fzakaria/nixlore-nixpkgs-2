From: "0xMRTT" <0xMRTT@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] imaginer: 0.1.3 -> 0.1.5
Date: Fri, 12 May 2023 14:10:47 +0000
Message-ID: <231479.patch.497dac7cdb18@nixpkgs.nixlore.dev>
In-Reply-To: <231479@nixpkgs.nixlore.dev>
References: <231479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231479/commits/497dac7cdb18a9a8cffae87c6186fe352b9bca53
X-GitHub-Login: 0xMRTT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/imaginer/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/imaginer/default.nix b/pkgs/applications/misc/imaginer/default.nix
index 156cb26a3c29..523a9052fb24 100644
--- a/pkgs/applications/misc/imaginer/default.nix
+++ b/pkgs/applications/misc/imaginer/default.nix
@@ -24,7 +24,7 @@ python3Packages.buildPythonApplication rec {
     owner = "ImaginerApp";
     repo = "Imaginer";
     rev = "v${version}";
-    hash = "sha256-x1ZnmfaMfxnITiuFDlMPfTU8KZbd1ME9jDevnlsrbJs=";
+    hash = "sha256-rmMCflFJaj1CCMuFhl8DWMl53pOtc0D+TYs4f32Kh9Y=";
   };
 
   format = "other";
