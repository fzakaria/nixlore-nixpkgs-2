From: "Ellis Gibbons" <egibbons256@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] add spectre256 as a maintainer
Date: Thu, 18 May 2023 16:38:19 +0000
Message-ID: <232651.patch.60a74a816815@nixpkgs.nixlore.dev>
In-Reply-To: <232651@nixpkgs.nixlore.dev>
References: <232651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232651/commits/60a74a81681506d17e3c936a62870259416d4081
X-GitHub-Login: spectre256
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 8065425973f9..504c0a1d6038 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -14782,6 +14782,12 @@
     githubId = 2825204;
     name = "Steven Pease";
   };
+  spectre256 = {
+    name = "Ellis Gibbons";
+    email = "egibbons256@gmail.com";
+    github = "spectre256";
+    githubId = 72505298;
+  };
   spencerjanssen = {
     email = "spencerjanssen@gmail.com";
     matrix = "@sjanssen:matrix.org";
