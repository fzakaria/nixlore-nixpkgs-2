From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linux_testing: 7.4-rc6 -> 7.4-rc7
Date: Mon, 14 Dec 2026 02:32:30 +0000
Message-ID: <602156.patch.d103c7e91d7f@nixpkgs.nixlore.dev>
In-Reply-To: <602156@nixpkgs.nixlore.dev>
References: <602156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602156/commits/d103c7e91d7fc385ee20076ba22b6995fc078213
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0a7641aa049c416400776c1387bc170a51ba1641)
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
