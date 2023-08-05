From: "Udo Sauer" <udo.sauer@bevuta.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add fernsehmuell
Date: Sat, 05 Aug 2023 12:01:17 +0000
Message-ID: <247328.patch.21a524d45a55@nixpkgs.nixlore.dev>
In-Reply-To: <247328@nixpkgs.nixlore.dev>
References: <247328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247328/commits/21a524d45a55ced3be20a7b96bafcf931dd8527c
X-GitHub-Login: fernsehmuell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 8a468301ea5d..a3bef793fd30 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -5488,6 +5488,13 @@
       }
     ];
   };
+  fernsehmuell = {
+    email = "fernsehmuel@googlemail.com";
+    matrix = "@fernsehmuell:matrix.org";
+    github = "fernsehmuell";
+    githubId = 5198058;
+    name = "Udo Sauer";
+  };
   ffinkdevs = {
     email = "fink@h0st.space";
     github = "ffinkdevs";
