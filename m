From: "witcher" <witcher@wiredspace.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] signal-desktop-beta: v6.11.0-beta.2 -> v6.15.0-beta.1
Date: Mon, 17 Apr 2023 11:14:57 +0000
Message-ID: <226622.patch.cd330034a758@nixpkgs.nixlore.dev>
In-Reply-To: <226622@nixpkgs.nixlore.dev>
References: <226622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226622/commits/cd330034a758a18d997721f1de38bb98880564e0
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 6036c9910617bf470ff280779681285678bc0208)
---
 .../networking/instant-messengers/signal-desktop/default.nix  | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/signal-desktop/default.nix b/pkgs/applications/networking/instant-messengers/signal-desktop/default.nix
index aa8d29b5c664..05b36cf4fe36 100644
--- a/pkgs/applications/networking/instant-messengers/signal-desktop/default.nix
+++ b/pkgs/applications/networking/instant-messengers/signal-desktop/default.nix
@@ -6,7 +6,7 @@
   };
   signal-desktop-beta = {
     dir = "Signal Beta";
-    version = "6.11.0-beta.2";
-    hash = "sha256-tw8VsPC0shKIN13ICD0PVKhKxA7rdj16r2lP2UEJGsY=";
+    version = "6.15.0-beta.1";
+    hash = "sha256-aeJGwBoAs6iDpVjBzlcs7q9Jvn/h3KLcCV3m1yjMTNQ=";
   };
 }
