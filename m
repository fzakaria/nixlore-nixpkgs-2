From: "hdhog" <hdhog@hdhog.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] fix name in mantainers list
Date: Sat, 07 Aug 2021 12:11:33 +0000
Message-ID: <133012.patch.46f7ab915960@nixpkgs.nixlore.dev>
In-Reply-To: <133012@nixpkgs.nixlore.dev>
References: <133012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133012/commits/46f7ab915960b3d95c8296157309dfe1d9172544
X-GitHub-Login: hdhog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 2ca402ad95b4..42e328e6fcb8 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -4230,6 +4230,7 @@
     name = "Hans-Christian Esperer";
   };
   hdhog = {
+    name = "Serg Larchenko";
     email = "hdhog@hdhog.ru";
     github = "hdhog";
     githubId = 386666;
