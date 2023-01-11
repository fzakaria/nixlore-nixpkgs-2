From: "Ian Kerins" <ianskerins@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] invidious: unstable-2023-01-08 -> unstable-2023-01-10
Date: Wed, 11 Jan 2023 04:37:10 +0000
Message-ID: <210152.patch.1ee7fa3882cd@nixpkgs.nixlore.dev>
In-Reply-To: <210152@nixpkgs.nixlore.dev>
References: <210152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210152/commits/1ee7fa3882cd250e8447ee8fb8ea36ce6715f72d
X-GitHub-Login: isker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At long last, this restores pagination to the channel view.
---
 pkgs/servers/invidious/versions.json | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/invidious/versions.json b/pkgs/servers/invidious/versions.json
index b41eddff1e46..005627dd7e9d 100644
--- a/pkgs/servers/invidious/versions.json
+++ b/pkgs/servers/invidious/versions.json
@@ -4,9 +4,9 @@
     "sha256": "sha256-EU6T9yQCdOLx98Io8o01rEsgxDFF/Xoy42LgPopD2/A="
   },
   "invidious": {
-    "rev": "927c37ce3eb306fe6a02c0fdb9e3ee0a837e84d2",
-    "sha256": "sha256-l5DDSopd4ueA0IoPovIPjGqCm3LZE8802Sh2EduLtuU=",
-    "version": "unstable-2023-01-08"
+    "rev": "05258d56bdc3f4de1f0da0c0dbd2d540f68cbdd5",
+    "sha256": "sha256-5vA9LCtHgXj7Pn5U/oLDKnwR/ZNtayl2QBA9jkzs98E=",
+    "version": "unstable-2023-01-10"
   },
   "lsquic": {
     "sha256": "sha256-hG8cUvhbCNeMOsKkaJlgGpzUrIx47E/WhmPIdI5F3qM=",
