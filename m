From: "allusive-dev" <jasper@allusive.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add allusive
Date: Tue, 03 Oct 2023 03:32:49 +0000
Message-ID: <258711.patch.acf6f9c869b3@nixpkgs.nixlore.dev>
In-Reply-To: <258711@nixpkgs.nixlore.dev>
References: <258711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258711/commits/acf6f9c869b3b3b582bebba4902bb59f20946ac5
X-GitHub-Login: allusive-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 8b771a03a051..3cf95809416f 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -829,6 +829,12 @@
     githubId = 5892756;
     name = "Alec Snyder";
   };
+  allusive = {
+    email = "jasper@allusive.dev";
+    name = "Allusive";
+    github = "allusive-dev";
+    githubId = 99632976;
+  };
   almac = {
     email = "alma.cemerlic@gmail.com";
     github = "a1mac";
