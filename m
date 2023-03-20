From: "lizelive" <github@lize.live>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] add @devcontainers/cli
Date: Mon, 20 Mar 2023 00:39:10 +0000
Message-ID: <222114.patch.0865e9c72232@nixpkgs.nixlore.dev>
In-Reply-To: <222114@nixpkgs.nixlore.dev>
References: <222114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222114/commits/0865e9c72232ec84e67ef3a753295c4eea762527
X-GitHub-Login: lizelive
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/node-packages/node-packages.json | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/node-packages/node-packages.json b/pkgs/development/node-packages/node-packages.json
index c4213f0b8c83..86b4e479063b 100644
--- a/pkgs/development/node-packages/node-packages.json
+++ b/pkgs/development/node-packages/node-packages.json
@@ -7,6 +7,7 @@
 , "@bitwarden/cli"
 , "@commitlint/cli"
 , "@commitlint/config-conventional"
+, "@devcontainers/cli"
 , "@emacs-eask/cli"
 , "@forge/cli"
 , "@google/clasp"
