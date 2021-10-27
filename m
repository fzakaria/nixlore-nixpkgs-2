From: "Gabriel Lievano" <gabriellievano@bytedance.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add rgnns
Date: Wed, 27 Oct 2021 19:03:48 +0000
Message-ID: <143211.patch.cc88b54783c7@nixpkgs.nixlore.dev>
In-Reply-To: <143211@nixpkgs.nixlore.dev>
References: <143211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143211/commits/cc88b54783c74015837cb4b0ba7970b2559abd1f
X-GitHub-Login: rgnns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 57224c438daf..089026328022 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -9535,6 +9535,12 @@
     githubId = 165283;
     name = "Alexey Kutepov";
   };
+  rgnns = {
+    email = "gl@gabriellievano.com";
+    github = "rgnns";
+    githubId = 811827;
+    name = "Gabriel Lievano";
+  };
   rgrunbla = {
     email = "remy@grunblatt.org";
     github = "rgrunbla";
