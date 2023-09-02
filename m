From: "lois.postula" <lois.postula@foresightmining.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] maintainers: add lpostula
Date: Sat, 02 Sep 2023 16:46:42 +0000
Message-ID: <252973.patch.69ea4d77e0f2@nixpkgs.nixlore.dev>
In-Reply-To: <252973@nixpkgs.nixlore.dev>
References: <252973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252973/commits/69ea4d77e0f2beec948dc718977cc5d1fca5e774
X-GitHub-Login: loispostula
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 79cca0e7b0907..5a11e97693d4f 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -10033,6 +10033,15 @@
     githubId = 10626;
     name = "Andreas Wagner";
   };
+  lpostula = {
+    email = "lois@postu.la";
+    github = "loispostula";
+    githubId = 1423612;
+    name = "Loïs Postula";
+    keys = [{
+      fingerprint = "0B4A E7C7 D3B7 53F5 3B3D  774C 3819 3C6A 09C3 9ED1";
+    }];
+  };
   lrewega = {
     email = "lrewega@c32.ca";
     github = "lrewega";
