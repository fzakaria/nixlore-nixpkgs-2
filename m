From: "ThePixelCode" <72231627+thepixelcode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] added key fingerprint
Date: Mon, 11 Sep 2023 03:21:23 +0000
Message-ID: <254488.patch.a0335865c8f9@nixpkgs.nixlore.dev>
In-Reply-To: <254488@nixpkgs.nixlore.dev>
References: <254488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254488/commits/a0335865c8f9e39dc6118fec9003a91efcb79980
X-GitHub-Login: ThePixelCode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 22736c4e3f7a..b7370a6e2d15 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -17105,6 +17105,9 @@
     name = "Samuel B.";
     github = "ThePixelCode";
     githubId = 72231627;
+    keys = [{
+      fingerprint = "1EF0 5842 E1A3 0B5E 8BC7  9C45 5857 82E5 A293 CE70";
+    }];
   };
   therealansh = {
     email = "tyagiansh23@gmail.com";
