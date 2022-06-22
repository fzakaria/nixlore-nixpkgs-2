From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] luarocks-packages.csv: add luajson
Date: Wed, 22 Jun 2022 11:13:22 +0000
Message-ID: <178557.patch.a5bfa89bc86f@nixpkgs.nixlore.dev>
In-Reply-To: <178557@nixpkgs.nixlore.dev>
References: <178557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178557/commits/a5bfa89bc86ff5c29760825c7080a2211aa24f83
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/scripts/luarocks-packages.csv | 1 +
 1 file changed, 1 insertion(+)

diff --git a/maintainers/scripts/luarocks-packages.csv b/maintainers/scripts/luarocks-packages.csv
index c7b1e405ebba..34e7a5144f63 100644
--- a/maintainers/scripts/luarocks-packages.csv
+++ b/maintainers/scripts/luarocks-packages.csv
@@ -60,6 +60,7 @@ luaevent,,,,,,
 luaexpat,,,,1.4.1-1,,arobyn flosse
 luaffi,,,http://luarocks.org/dev,,,
 luafilesystem,,,,1.7.0-2,,flosse
+luajson,,,,,,
 lualogging,,,,,,
 luaossl,,,,,lua5_1,
 luaposix,,,,34.1.1-1,,vyp lblasc
