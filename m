From: "Frederik Rietdijk" <frederik.rietdijk@nash-renewables.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python311: 3.11.5 -> 3.11.6
Date: Mon, 09 Oct 2023 08:49:04 +0000
Message-ID: <259943.patch.a778196f8b0d@nixpkgs.nixlore.dev>
In-Reply-To: <259943@nixpkgs.nixlore.dev>
References: <259943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259943/commits/a778196f8b0dfc1e183102423c58e59cf1077dbd
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/python/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/python/default.nix b/pkgs/development/interpreters/python/default.nix
index 34eeef9090dd..b0558d976903 100644
--- a/pkgs/development/interpreters/python/default.nix
+++ b/pkgs/development/interpreters/python/default.nix
@@ -30,10 +30,10 @@
       sourceVersion = {
         major = "3";
         minor = "11";
-        patch = "5";
+        patch = "6";
         suffix = "";
       };
-      hash = "sha256-hc0S6c8dbVpF8X96/hzr5+5ijTKCKBxJLoat9jbe+j8=";
+      hash = "sha256-D6t4+n8TP084IQxiYNkNfA1ccZhEZBnOBX7HrC5vXzg=";
     };
   };
 
