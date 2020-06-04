From: "tuedel" <tuedel@tdl.gr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nodePackages.rollup: init
Date: Thu, 04 Jun 2020 22:15:08 +0000
Message-ID: <89509.patch.613934705e63@nixpkgs.nixlore.dev>
In-Reply-To: <89509@nixpkgs.nixlore.dev>
References: <89509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89509/commits/613934705e637481c0c47784071261dfac6c5906
X-GitHub-Login: tuedel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/node-packages/node-packages.json | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/node-packages/node-packages.json b/pkgs/development/node-packages/node-packages.json
index 9ea5b2ec15d9..4d7267533077 100644
--- a/pkgs/development/node-packages/node-packages.json
+++ b/pkgs/development/node-packages/node-packages.json
@@ -144,6 +144,7 @@
 , "react-native-cli"
 , "react-tools"
 , "reveal.js"
+, "rollup"
 , { "rust-analyzer-build-deps": "../../misc/vscode-extensions/rust-analyzer/build-deps" }
 , "s3http"
 , "semver"
