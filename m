From: "workflow" <4farlion@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] vimPlugins.coc-flutter: init at 1.9.7
Date: Fri, 30 Jul 2021 05:01:28 +0000
Message-ID: <132019.patch.b45fbd05f3cf@nixpkgs.nixlore.dev>
In-Reply-To: <132019@nixpkgs.nixlore.dev>
References: <132019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132019/commits/b45fbd05f3cf05905484a57863a3e3daf7e30784
X-GitHub-Login: workflow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/overrides.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index 8b55c1706939..db7da93649e8 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -1116,6 +1116,7 @@ self: super: {
       "coc-emmet"
       "coc-eslint"
       "coc-explorer"
+      "coc-flutter"
       "coc-git"
       "coc-go"
       "coc-highlight"
