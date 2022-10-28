From: "Daniel Gollings" <daniel@keana.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] chore: added self to list of maintainers
Date: Fri, 28 Oct 2022 11:20:26 +0000
Message-ID: <198259.patch.848d315f929c@nixpkgs.nixlore.dev>
In-Reply-To: <198259@nixpkgs.nixlore.dev>
References: <198259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198259/commits/848d315f929c257fb65ad93bc3ce2c0142533c32
X-GitHub-Login: DGollings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index d9903128c73d..074ed6eab6e3 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -3372,6 +3372,12 @@
     githubId = 33262214;
     name = "Dawid Gliwka";
   };
+  dgollings = {
+    email = "daniel.gollings+nixpkgs@gmail.com";
+    github = "dgollings";
+    githubId = 2032823;
+    name = "Daniel Gollings";
+  };
   dgonyeo = {
     email = "derek@gonyeo.com";
     github = "dgonyeo";
