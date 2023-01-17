From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/16] s6-portable-utils: 2.2.5.0 -> 2.2.5.1
Date: Tue, 17 Jan 2023 16:55:58 +0000
Message-ID: <211257.patch.8c141071b0dc@nixpkgs.nixlore.dev>
In-Reply-To: <211257@nixpkgs.nixlore.dev>
References: <211257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211257/commits/8c141071b0dc7c2177734170721bf8f6579973c0
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../skaware-packages/s6-portable-utils/default.nix            | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/skaware-packages/s6-portable-utils/default.nix b/pkgs/development/skaware-packages/s6-portable-utils/default.nix
index 490a38e1031b..9b73c1ac9bc0 100644
--- a/pkgs/development/skaware-packages/s6-portable-utils/default.nix
+++ b/pkgs/development/skaware-packages/s6-portable-utils/default.nix
@@ -4,8 +4,8 @@ with skawarePackages;
 
 buildPackage {
   pname = "s6-portable-utils";
-  version = "2.2.5.0";
-  sha256 = "sha256-67OfiTT9NvJdMTUuYbvZTcArHp8EQRhQ0v2WWL2RbjY=";
+  version = "2.2.5.1";
+  sha256 = "RXMd0uZ0QNEk55sIRDGh66jC0SN/Fyi2l35TOv93ra4=";
 
   description = "A set of tiny general Unix utilities optimized for simplicity and small size";
 
