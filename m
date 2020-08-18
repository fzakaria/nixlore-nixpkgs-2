From: "kon8522" <jim.anders@kroger.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Add vscode json language server
Date: Tue, 18 Aug 2020 16:29:35 +0000
Message-ID: <95760.patch.a2138186614b@nixpkgs.nixlore.dev>
In-Reply-To: <95760@nixpkgs.nixlore.dev>
References: <95760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95760/commits/a2138186614b7db53b0800be9fd01a085f95f7b7
X-GitHub-Login: thoreinstein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/node-packages/node-packages.json | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/node-packages/node-packages.json b/pkgs/development/node-packages/node-packages.json
index 69a61caae150..df5d4e68a54b 100644
--- a/pkgs/development/node-packages/node-packages.json
+++ b/pkgs/development/node-packages/node-packages.json
@@ -199,6 +199,7 @@
 , "vim-language-server"
 , "vscode-css-languageserver-bin"
 , "vscode-html-languageserver-bin"
+, "vscode-json-languageserver-bin"
 , "vue-cli"
 , "vue-language-server"
 , "web-ext"
