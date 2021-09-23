From: "Olmo Kramer" <olmo@codegrade.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Remove trailing whitespace
Date: Thu, 23 Sep 2021 22:36:03 +0000
Message-ID: <139243.patch.912ee876da7b@nixpkgs.nixlore.dev>
In-Reply-To: <139243@nixpkgs.nixlore.dev>
References: <139243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139243/commits/912ee876da7b92c2b298933abb2012c8f293a17c
X-GitHub-Login: olmokramer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/vim-plugins/generated.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/misc/vim-plugins/generated.nix b/pkgs/misc/vim-plugins/generated.nix
index 57cceff72a03..df4942fdbd74 100644
--- a/pkgs/misc/vim-plugins/generated.nix
+++ b/pkgs/misc/vim-plugins/generated.nix
@@ -6459,7 +6459,7 @@ final: prev:
     };
     meta.homepage = "https://github.com/PeterRincker/vim-argumentative/";
   };
-  
+
   vim-argwrap = buildVimPluginFrom2Nix {
     pname = "vim-argwrap";
     version = "2021-06-11";
