From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] .github/CODEOWNERS: add jonringer to neovim
Date: Tue, 03 Nov 2020 01:56:36 +0000
Message-ID: <102569.patch.e2b32e056755@nixpkgs.nixlore.dev>
In-Reply-To: <102569@nixpkgs.nixlore.dev>
References: <102569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102569/commits/e2b32e0567551ca43471e1bf1923bb8c928ae6fa
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/CODEOWNERS | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/.github/CODEOWNERS b/.github/CODEOWNERS
index 7d6d7205a144..0da1e4c91a77 100644
--- a/.github/CODEOWNERS
+++ b/.github/CODEOWNERS
@@ -176,6 +176,9 @@
 /pkgs/applications/editors/emacs       @adisbladis
 /pkgs/top-level/emacs-packages.nix     @adisbladis
 
+# Neovim
+/pkgs/applications/editors/neovim      @jonringer
+
 # VimPlugins
 /pkgs/misc/vim-plugins         @jonringer @softinio
 
