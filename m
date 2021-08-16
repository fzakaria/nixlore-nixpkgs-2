From: "Matthieu Coudron" <mcoudron@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] luaPackages.luadoc: remove since last update in 2013
Date: Mon, 16 Aug 2021 16:59:44 +0000
Message-ID: <134336.patch.24ac87c440a1@nixpkgs.nixlore.dev>
In-Reply-To: <134336@nixpkgs.nixlore.dev>
References: <134336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134336/commits/24ac87c440a1b9f6f2ca8b653d1242d3ee1497b7
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

no update in 7 years, link towards source doesn't work anymore https://luarocks.org/modules/luarocks/luadoc/3.0.1-1
---
 maintainers/scripts/luarocks-packages.csv | 1 -
 1 file changed, 1 deletion(-)

diff --git a/maintainers/scripts/luarocks-packages.csv b/maintainers/scripts/luarocks-packages.csv
index 611168110733..665902270b40 100644
--- a/maintainers/scripts/luarocks-packages.csv
+++ b/maintainers/scripts/luarocks-packages.csv
@@ -50,7 +50,6 @@ luadbi,,,,,,
 luadbi-mysql,,,,,,
 luadbi-postgresql,,,,,,
 luadbi-sqlite3,,,,,,
-luadoc,,,,,,
 luaepnf,,,,,,
 luaevent,,,,,,
 luaexpat,,,,1.3.0-1,,arobyn flosse
