From: "Bauke" <me@bauke.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add Bauke
Date: Mon, 23 Jan 2023 13:15:00 +0000
Message-ID: <212262.patch.8a954b2151ba@nixpkgs.nixlore.dev>
In-Reply-To: <212262@nixpkgs.nixlore.dev>
References: <212262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212262/commits/8a954b2151bac797b6826ace887a85f19d86cb1f
X-GitHub-Login: Bauke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 7d031b591356..843086e95542 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -1621,6 +1621,16 @@
     githubId = 45811;
     name = "Svein Ove Aas";
   };
+  Bauke = {
+    name = "Bauke";
+    email = "me@bauke.xyz";
+    matrix = "@baukexyz:matrix.org";
+    github = "Bauke";
+    githubId = 19501722;
+    keys = [{
+      fingerprint = "C593 27B5 9D0F 2622 23F6  1D03 C1C0 F299 52BC F558";
+    }];
+  };
   bb010g = {
     email = "me@bb010g.com";
     matrix = "@bb010g:matrix.org";
