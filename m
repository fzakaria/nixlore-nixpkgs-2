From: "Ilan Joselevich" <personal@ilanjoselevich.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/12] Add myself as a maintainer
Date: Mon, 05 Jul 2021 17:06:22 +0000
Message-ID: <129344.patch.975a9709abd1@nixpkgs.nixlore.dev>
In-Reply-To: <129344@nixpkgs.nixlore.dev>
References: <129344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129344/commits/975a9709abd1ff1dbbb0e9ad5ad349f53a5a29b3
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 99bddfb36e16..5f57c1abb5b4 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -11980,4 +11980,10 @@
     github = "zupo";
     githubId = 311580;
   };
+  kranzes = {
+    name = "Ilan Joselevich";
+    email = "personal@ilanjoselevich.com";
+    github = "Kranzes";
+    githubId = 56614642;
+  };
 }
