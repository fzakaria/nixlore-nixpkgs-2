From: "The Hedgehog" <me@thehedgehog.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] vimPlugins.vim-clap: Update cargoSha256 hash
Date: Wed, 27 Jul 2022 11:16:59 +0000
Message-ID: <183091.patch.2859cdb25a54@nixpkgs.nixlore.dev>
In-Reply-To: <183091@nixpkgs.nixlore.dev>
References: <183091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183091/commits/2859cdb25a54ff040df79ee252a0eecca472da22
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/overrides.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index d4e415f1059c..b2477665ec90 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -978,7 +978,7 @@ self: super: {
             libiconv
           ];
 
-          cargoSha256 = "sha256-9Vr1gpggfAQlMgM/s8j6FTTYFppHql2PQ7cPtg1wNmo=";
+          cargoSha256 = "sha256-prqS4cx5T+EiilXf3v7ResNBtgst0Kpgvayknf0QDXA=";
         };
       in
       ''
