From: "Colton Donnelly" <colton@donn.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] coffeescript: fix deprecation by renaming from coffee-script to coffeescript
Date: Wed, 30 Aug 2023 22:02:54 +0000
Message-ID: <252449.patch.e59459d005a4@nixpkgs.nixlore.dev>
In-Reply-To: <252449@nixpkgs.nixlore.dev>
References: <252449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252449/commits/e59459d005a4e5154356d9cf2368a679e07ef8a8
X-GitHub-Login: cdmistman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/node-packages/node-packages.json | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/node-packages/node-packages.json b/pkgs/development/node-packages/node-packages.json
index c1ab80cde5de4..956b2815d8f72 100644
--- a/pkgs/development/node-packages/node-packages.json
+++ b/pkgs/development/node-packages/node-packages.json
@@ -91,7 +91,7 @@
 , "coc-yaml"
 , "coc-yank"
 , "code-theme-converter"
-, "coffee-script"
+, "coffeescript"
 , "coinmon"
 , "concurrently"
 , "conventional-changelog-cli"
