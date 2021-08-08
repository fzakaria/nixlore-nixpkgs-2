From: "Ilan Joselevich" <personal@ilanjoselevich.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] maintainers: add kranzes
Date: Sun, 08 Aug 2021 10:47:19 +0000
Message-ID: <133116.patch.3ca9226b93a3@nixpkgs.nixlore.dev>
In-Reply-To: <133116@nixpkgs.nixlore.dev>
References: <133116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133116/commits/3ca9226b93a358896a81e993176522f14e6c8ec3
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit dff520a9e0fc8d60f3cc6543cb32d4bd66010f4d)
Signed-off-by: Domen Kožar <domen@dev.si>
---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index eb42ca53cd2c..08a24a4f3482 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -5417,6 +5417,12 @@
     githubId = 735008;
     name = "Louis Taylor";
   };
+  kranzes = {
+    email = "personal@ilanjoselevich.com";
+    github = "Kranzes";
+    githubId = 56614642;
+    name = "Ilan Joselevich";
+  };
   krav = {
     email = "kristoffer@microdisko.no";
     github = "krav";
