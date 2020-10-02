From: "hloeffler" <hloeffler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add hloeffler
Date: Fri, 02 Oct 2020 20:39:39 +0000
Message-ID: <99422.patch.d07c6856cbbd@nixpkgs.nixlore.dev>
In-Reply-To: <99422@nixpkgs.nixlore.dev>
References: <99422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99422/commits/d07c6856cbbd4260bedf3c12f0329c135e2b3a5d
X-GitHub-Login: hloeffler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 8dd51baed531..0a044f160410 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -9750,4 +9750,10 @@
       fingerprint = "8597 4506 EC69 5392 0443  0805 9D98 CDAC FF04 FD78";
     }];
   };
+  hloeffler = {
+    name = "Hauke Löffler";
+    email = "nix@hauke-loeffler.de";
+    github = "hloeffler";
+    githubId = 6627191;
+  };
 }
