From: =?utf-8?q?Florian_Str=C3=B6ger?= <florian@florianstroeger.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add preisschild
Date: Tue, 27 Oct 2020 18:38:33 +0000
Message-ID: <101865.patch.6f829d2cd92e@nixpkgs.nixlore.dev>
In-Reply-To: <101865@nixpkgs.nixlore.dev>
References: <101865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101865/commits/6f829d2cd92e800ed5f29e8d3f49321dd6b6deee
X-GitHub-Login: Preisschild
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index c0b1ae06abe5..a11fb4f577f0 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -6889,6 +6889,12 @@
       fingerprint = "240B 57DE 4271 2480 7CE3  EAC8 4F74 D536 1C4C A31E";
     }];
   };
+  preisschild = {
+    email = "florian@florianstroeger.com";
+    github = "Preisschild";
+    githubId = 11898437;
+    name = "Florian Ströger";
+  };
   priegger = {
     email = "philipp@riegger.name";
     github = "priegger";
