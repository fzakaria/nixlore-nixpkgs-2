From: "Jason Pickens" <jasonpickensnz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] chromiumDev: init at 102.0.4997.0 (darwin)
Date: Wed, 02 Mar 2022 08:59:50 +0000
Message-ID: <162467.patch.ee3962e34b9e@nixpkgs.nixlore.dev>
In-Reply-To: <162467@nixpkgs.nixlore.dev>
References: <162467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162467/commits/ee3962e34b9e83fb38a4d068dd1d987bf2b55304
X-GitHub-Login: steinybot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/browsers/chromium/upstream-info.json             | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/networking/browsers/chromium/upstream-info.json b/pkgs/applications/networking/browsers/chromium/upstream-info.json
index 9fef66946662..c13641c4607f 100644
--- a/pkgs/applications/networking/browsers/chromium/upstream-info.json
+++ b/pkgs/applications/networking/browsers/chromium/upstream-info.json
@@ -36,6 +36,8 @@
     }
   },
   "dev": {
+    "version_darwin": "102.0.4997.0",
+    "sha256_darwin": "12hi4nyanbjxiizp5gajknl6ppm2lfnik8kava6azvfvpwr2j73x",
     "version": "102.0.4997.0",
     "sha256": "05y9b426wcarq18faw5i79qrfqy158dinvba5d7lwrcjnbqyfr1f",
     "sha256bin64": "0846y3dbs7vghrb8s2s57a2lk7a0x2dha5q0d915qrn29g5x9c6p",
