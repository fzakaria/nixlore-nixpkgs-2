From: "Otto Sabart" <seberm@seberm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] zabbix40: 4.0.37 -> 4.0.44
Date: Tue, 28 Mar 2023 15:52:09 +0000
Message-ID: <223592.patch.34eb88e5c234@nixpkgs.nixlore.dev>
In-Reply-To: <223592@nixpkgs.nixlore.dev>
References: <223592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223592/commits/34eb88e5c23454eb8b707e63a2c77277b8764c55
X-GitHub-Login: seberm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/monitoring/zabbix/versions.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/monitoring/zabbix/versions.nix b/pkgs/servers/monitoring/zabbix/versions.nix
index 0d68a20b8253..c36cd1487e70 100644
--- a/pkgs/servers/monitoring/zabbix/versions.nix
+++ b/pkgs/servers/monitoring/zabbix/versions.nix
@@ -12,7 +12,7 @@ generic: {
   };
 
   v40 = generic {
-    version = "4.0.37";
-    sha256 = "sha256-Wuexl8I2zA63jyTRDe8bMSP++imwSOxc4LEdUnH8jps=";
+    version = "4.0.44";
+    sha256 = "sha256-qB3hSHnPffenBC6gv/QQXJuVpj4/oN4/jt/O6QmiX+c=";
   };
 }
