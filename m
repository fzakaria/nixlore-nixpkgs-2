From: "Alessandro Barenghi" <alessandro.barenghi@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add akkesm
Date: Wed, 01 Dec 2021 15:13:13 +0000
Message-ID: <148161.patch.f1871f04f398@nixpkgs.nixlore.dev>
In-Reply-To: <148161@nixpkgs.nixlore.dev>
References: <148161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148161/commits/f1871f04f39815ce15076a778105e31084bcec48
X-GitHub-Login: akkesm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 628002c591a3..01370458b58e 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -417,6 +417,16 @@
     github = "akho";
     githubId = 104951;
   };
+  akkesm = {
+    name = "Alessandro Barenghi";
+    email = "alessandro.barenghi@tuta.io";
+    github = "akkesm";
+    githubId = 56970006;
+    keys = [{
+      longkeyid = "ed25519/0x0D6BFC01D45EDADD";
+      fingerprint = "50E2 669C AB38 2F4A 5F72  1667 0D6B FC01 D45E DADD";
+    }];
+  };
   akru = {
     email = "mail@akru.me";
     github = "akru";
