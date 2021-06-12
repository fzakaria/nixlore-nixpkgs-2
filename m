From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update pkgs/development/python-modules/staticjinja/default.nix
Date: Sat, 12 Jun 2021 16:30:39 +0000
Message-ID: <126690.patch.d9e92c922fbc@nixpkgs.nixlore.dev>
In-Reply-To: <126690@nixpkgs.nixlore.dev>
References: <126690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126690/commits/d9e92c922fbc599cd49d7fc3cd2d03d94e0569b4
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/staticjinja/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/staticjinja/default.nix b/pkgs/development/python-modules/staticjinja/default.nix
index 9551dbd793b4..0681218cd0a5 100644
--- a/pkgs/development/python-modules/staticjinja/default.nix
+++ b/pkgs/development/python-modules/staticjinja/default.nix
@@ -8,7 +8,6 @@
 , pytestCheckHook
 , pytest-check
 , markdown
-
 , testVersion
 , staticjinja
 }:
