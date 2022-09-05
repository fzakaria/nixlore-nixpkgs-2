From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/19] linux/hardened/patches/5.10: 5.10.140-hardened1 -> 5.10.141-hardened1
Date: Mon, 05 Sep 2022 17:14:12 +0000
Message-ID: <189883.patch.0ee000bdc641@nixpkgs.nixlore.dev>
In-Reply-To: <189883@nixpkgs.nixlore.dev>
References: <189883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189883/commits/0ee000bdc6413e936b5ba825ed16cce093bd5ef5
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/hardened/patches.json | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/hardened/patches.json b/pkgs/os-specific/linux/kernel/hardened/patches.json
index 4f6ecf021f90..9053d6ef088b 100644
--- a/pkgs/os-specific/linux/kernel/hardened/patches.json
+++ b/pkgs/os-specific/linux/kernel/hardened/patches.json
@@ -22,12 +22,12 @@
     "5.10": {
         "patch": {
             "extra": "-hardened1",
-            "name": "linux-hardened-5.10.140-hardened1.patch",
-            "sha256": "0352nh6r9p3djk07lprjpmd8q17kkqb5pi2zwrywlxrzws4wqhzh",
-            "url": "https://github.com/anthraxx/linux-hardened/releases/download/5.10.140-hardened1/linux-hardened-5.10.140-hardened1.patch"
+            "name": "linux-hardened-5.10.141-hardened1.patch",
+            "sha256": "1pzrm9zvgmydssqd8dm9gyi9cn7ywj5w9jvhgbfdzxmpwvngxpli",
+            "url": "https://github.com/anthraxx/linux-hardened/releases/download/5.10.141-hardened1/linux-hardened-5.10.141-hardened1.patch"
         },
-        "sha256": "00v8mdbc8ndx29grfnlf49ifikqxnl25zn0243j3bgclvfyxipx4",
-        "version": "5.10.140"
+        "sha256": "1wqf38nasmyzan83r0268bxixr0fddxvkg760zp2x0wnby9zsyi4",
+        "version": "5.10.141"
     },
     "5.15": {
         "patch": {
