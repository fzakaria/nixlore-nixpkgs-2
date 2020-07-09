From: =?utf-8?q?J=C3=B6rg_Thalheim?= <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] Update doc/languages-frameworks/vim.section.md
Date: Thu, 09 Jul 2020 20:37:53 +0000
Message-ID: <92811.patch.22a8ee971d68@nixpkgs.nixlore.dev>
In-Reply-To: <92811@nixpkgs.nixlore.dev>
References: <92811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92811/commits/22a8ee971d6839dbede6a4a8e3ae48cf3674258f
X-GitHub-Login: a-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/languages-frameworks/vim.section.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/doc/languages-frameworks/vim.section.md b/doc/languages-frameworks/vim.section.md
index 981f205ead85..2eed9ab3c233 100644
--- a/doc/languages-frameworks/vim.section.md
+++ b/doc/languages-frameworks/vim.section.md
@@ -154,7 +154,7 @@ in
           ];
           opt = [];
         };
-        customRC = builtins.readFile ./../dotfiles/.vimrc;
+        # ...
       };
      }
     )
