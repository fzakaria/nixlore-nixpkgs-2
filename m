From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linux_testing: 7.4-rc6 -> 7.4-rc7
Date: Sun, 13 Dec 2026 22:56:41 +0000
Message-ID: <602106.patch.0a7641aa049c@nixpkgs.nixlore.dev>
In-Reply-To: <602106@nixpkgs.nixlore.dev>
References: <602106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602106/commits/0a7641aa049c416400776c1387bc170a51ba1641
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/kernels-org.json | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/kernels-org.json b/pkgs/os-specific/linux/kernel/kernels-org.json
index f9e69cdff279..836123484656 100644
--- a/pkgs/os-specific/linux/kernel/kernels-org.json
+++ b/pkgs/os-specific/linux/kernel/kernels-org.json
@@ -1,7 +1,7 @@
 {
     "testing": {
-        "version": "7.4-rc6",
-        "hash": "sha256-rEwk8f8ohDRuGbhUiHBP6A0Qo6sufeG1kg/6MSjazJY=",
+        "version": "7.4-rc7",
+        "hash": "sha256-m++f7QGJ6zVvYhSEDHlhMykjsPVdGPC/Gbrig4JHxlk=",
         "lts": false
     },
     "6.1": {
