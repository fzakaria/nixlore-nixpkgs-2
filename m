From: "Atemu" <atemu.main@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] linux_xanmod_latest: 6.1.12 -> 6.1.13
Date: Wed, 22 Feb 2023 19:27:18 +0000
Message-ID: <217729.patch.c60e3173b6dd@nixpkgs.nixlore.dev>
In-Reply-To: <217729@nixpkgs.nixlore.dev>
References: <217729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217729/commits/c60e3173b6dd593bf8ede4c6b7fe8ed87e1acaaf
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/xanmod-kernels.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
index 95b188984f63..c72bb2a628b6 100644
--- a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
+++ b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
@@ -9,8 +9,8 @@ let
   };
 
   mainVariant = {
-    version = "6.1.12";
-    hash = "sha256-nodVC9PFoIe/NVYfuVqqqYbhiIe9+K44kxfnlva2/b0=";
+    version = "6.1.13";
+    hash = "sha256-H3bEKPzwqpeDWlsj3ciP5D8NXVBvi+oKisWXveHnjLQ=";
     variant = "main";
   };
 
