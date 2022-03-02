From: "Jason Pickens" <jasonpickensnz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] chromiumBeta: init at 101.0.4951.34 (darwin)
Date: Wed, 02 Mar 2022 08:59:49 +0000
Message-ID: <162467.patch.68d107c85ad0@nixpkgs.nixlore.dev>
In-Reply-To: <162467@nixpkgs.nixlore.dev>
References: <162467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162467/commits/68d107c85ad0fdcf0cd24607cf0653bda4a60f31
X-GitHub-Login: steinybot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/browsers/chromium/upstream-info.json             | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/networking/browsers/chromium/upstream-info.json b/pkgs/applications/networking/browsers/chromium/upstream-info.json
index fcda775fbf90..9fef66946662 100644
--- a/pkgs/applications/networking/browsers/chromium/upstream-info.json
+++ b/pkgs/applications/networking/browsers/chromium/upstream-info.json
@@ -21,6 +21,8 @@
     }
   },
   "beta": {
+    "version_darwin": "101.0.4951.34",
+    "sha256_darwin": "1v51gh121c1s2qbcjc6i72cb2487dnwxpqaphax5294qw2kfw6i8",
     "version": "101.0.4951.34",
     "sha256": "1pqglzc8k31a4x06jn9pd6y8m4nmmb7rv5b3zancmh0d3z0nz3v5",
     "sha256bin64": "1zhif47j8nqglaj1z3ism3dl6z8n5ilyyr835an32mf6igkfj217",
