From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] lib: fix typos
Date: Sat, 20 May 2023 02:23:37 +0000
Message-ID: <232923.patch.c8fc2ec398ad@nixpkgs.nixlore.dev>
In-Reply-To: <232923@nixpkgs.nixlore.dev>
References: <232923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232923/commits/c8fc2ec398ad4017075e00319991399fe7a26b57
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/generators.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/generators.nix b/lib/generators.nix
index aace53e2f750..496845fc9ae4 100644
--- a/lib/generators.nix
+++ b/lib/generators.nix
@@ -431,7 +431,7 @@ ${expr "" v}
 
   /*
    Translate a simple Nix expression to Lua representation with occasional
-   Lua-inlines that can be construted by mkLuaInline function.
+   Lua-inlines that can be constructed by mkLuaInline function.
 
    Configuration:
      * multiline - by default is true which results in indented block-like view.
