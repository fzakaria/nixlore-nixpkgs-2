From: =?utf-8?q?Domen_Ko=C5=BEar?= <domen@dev.si>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add nodePackages.dotenv-vault
Date: Mon, 08 May 2023 10:08:58 +0000
Message-ID: <230648.patch.8fa10a0118e7@nixpkgs.nixlore.dev>
In-Reply-To: <230648@nixpkgs.nixlore.dev>
References: <230648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230648/commits/8fa10a0118e715b2dc2285bcd8466fe60a1488c0
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/node-packages/node-packages.json | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/node-packages/node-packages.json b/pkgs/development/node-packages/node-packages.json
index 9e32ac90f17c..09baec9249f4 100644
--- a/pkgs/development/node-packages/node-packages.json
+++ b/pkgs/development/node-packages/node-packages.json
@@ -124,6 +124,7 @@
 , "diagnostic-languageserver"
 , "diff2html-cli"
 , "dockerfile-language-server-nodejs"
+, "dotenv-vault"
 , "elasticdump"
 , "@electron-forge/cli"
 , "eas-cli"
