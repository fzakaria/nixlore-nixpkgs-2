From: "Aaron Andersen" <aaron@fosslib.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] zabbix: 4.0.33 -> 4.0.35
Date: Fri, 29 Oct 2021 17:36:49 +0000
Message-ID: <143706.patch.c1ca4ad12b87@nixpkgs.nixlore.dev>
In-Reply-To: <143706@nixpkgs.nixlore.dev>
References: <143706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143706/commits/c1ca4ad12b878b969d351528cc826b0cb5e73cb7
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/monitoring/zabbix/versions.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/monitoring/zabbix/versions.nix b/pkgs/servers/monitoring/zabbix/versions.nix
index 749b68bdcc80..d88604d503df 100644
--- a/pkgs/servers/monitoring/zabbix/versions.nix
+++ b/pkgs/servers/monitoring/zabbix/versions.nix
@@ -5,7 +5,7 @@ generic: {
   };
 
   v40 = generic {
-    version = "4.0.33";
-    sha256 = "05pdqiql6xv1l7cn2piydsfjiaw6np0rbl1n5wg7bc7r4ikiyp4v";
+    version = "4.0.35";
+    sha256 = "0qq49658b22xxsjlmldjqwssri16s1y3c0wj3a5hzs8sk5qclcr5";
   };
 }
