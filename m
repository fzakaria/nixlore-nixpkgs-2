From: "maralorn" <mail@maralorn.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nix-output-monitor: 2.0.0.0 -> 2.0.0.1
Date: Tue, 18 Oct 2022 01:43:30 +0000
Message-ID: <196509.patch.7db45269d618@nixpkgs.nixlore.dev>
In-Reply-To: <196509@nixpkgs.nixlore.dev>
References: <196509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196509/commits/7db45269d61846f1b4361e5a8f7a5ed976aa195f
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/nix/nix-output-monitor/generated-package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/nix/nix-output-monitor/generated-package.nix b/pkgs/tools/nix/nix-output-monitor/generated-package.nix
index 922a7f4e3994..c6a4b45a32fb 100644
--- a/pkgs/tools/nix/nix-output-monitor/generated-package.nix
+++ b/pkgs/tools/nix/nix-output-monitor/generated-package.nix
@@ -38,10 +38,10 @@
 }:
 mkDerivation {
   pname = "nix-output-monitor";
-  version = "2.0.0.0";
+  version = "2.0.0.1";
   src = fetchzip {
-    url = "https://github.com/maralorn/nix-output-monitor/archive/refs/tags/v2.0.0.0.tar.gz";
-    sha256 = "033582nzyi0hfis062cnz8lgx918lk1bmzfimsd78a9zzxn20frg";
+    url = "https://github.com/maralorn/nix-output-monitor/archive/refs/tags/v2.0.0.1.tar.gz";
+    sha256 = "1w3qcnn0n6a68x1bshnkvcgkmb8lwgbwm7wfcifgixczir3yrq55";
   };
   isLibrary = true;
   isExecutable = true;
