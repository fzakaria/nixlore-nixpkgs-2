From: "Sebastian Wendel" <nix@sourceindex.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] maintainers: add sourceindex
Date: Fri, 21 Oct 2022 15:11:04 +0000
Message-ID: <197076.patch.222f32243727@nixpkgs.nixlore.dev>
In-Reply-To: <197076@nixpkgs.nixlore.dev>
References: <197076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197076/commits/222f32243727fbd3481c03243538dc0f2c744099
X-GitHub-Login: SebastianWendel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index f4ee00d45446..80876c48b428 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -15732,4 +15732,11 @@
     github = "wuyoli";
     githubId = 104238274;
   };
+  sourceindex = {
+    name = "Sebastian Wendel";
+    email = "nix@sourceindex.de";
+    matrix = "@swendel:curious.bio";
+    github = "sourceindex";
+    githubId = 919570;
+  };
 }
