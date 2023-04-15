From: "Michael Weiss" <dev.primeos@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ungoogled-chromium: 112.0.5615.50 -> 112.0.5615.87
Date: Sat, 15 Apr 2023 19:37:43 +0000
Message-ID: <226332.patch.381e62d92359@nixpkgs.nixlore.dev>
In-Reply-To: <226332@nixpkgs.nixlore.dev>
References: <226332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226332/commits/381e62d923590f90153da1342446a782be60ad0e
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 5c67290228687191a4b0c0e5b9dbb366f302b8ba)
---
 .../networking/browsers/chromium/upstream-info.json       | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/networking/browsers/chromium/upstream-info.json b/pkgs/applications/networking/browsers/chromium/upstream-info.json
index 59e33e3c5315..947fcb45cc81 100644
--- a/pkgs/applications/networking/browsers/chromium/upstream-info.json
+++ b/pkgs/applications/networking/browsers/chromium/upstream-info.json
@@ -45,8 +45,8 @@
     }
   },
   "ungoogled-chromium": {
-    "version": "112.0.5615.50",
-    "sha256": "006x62z7cpb2aqi2q67l1n3nq1wyrmdgdnkdc46xjw751jax8h8j",
+    "version": "112.0.5615.87",
+    "sha256": "0p8iz37ilzfakkzr4j2mqv6xpdjzji0ixcpjhy74y4jpmq4b18kf",
     "sha256bin64": null,
     "deps": {
       "gn": {
@@ -56,8 +56,8 @@
         "sha256": "075p4jwk1apvwmqmvhwfw5f669ci7nxwjq9mz5aa2g5lz4fkdm4c"
       },
       "ungoogled-patches": {
-        "rev": "112.0.5615.50-1",
-        "sha256": "0axz76hbcc5h6gqv41yxd0yy9vcldps5xn9ffx98iyzghi76z1sa"
+        "rev": "112.0.5615.87-1",
+        "sha256": "19rdphf18v831pp8sdy6r446w8pbvcqh4bqixhm1rvj2q8pzmvla"
       }
     }
   }
