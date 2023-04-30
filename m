From: "Daniel Nagy" <danielnagy@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] .gitattributes: fix typo
Date: Sun, 30 Apr 2023 22:03:59 +0000
Message-ID: <229191.patch.4855d9a3df84@nixpkgs.nixlore.dev>
In-Reply-To: <229191@nixpkgs.nixlore.dev>
References: <229191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229191/commits/4855d9a3df84062e99455858c698c80e108adf51
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .gitattributes | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/.gitattributes b/.gitattributes
index d77c01fd626e..01d363cbb1c1 100644
--- a/.gitattributes
+++ b/.gitattributes
@@ -1,6 +1,6 @@
 **/deps.nix linguist-generated
 **/deps.json linguist-generated
-**/deps.toml lingust-generated
+**/deps.toml linguist-generated
 **/node-packages.nix linguist-generated
 
 pkgs/applications/editors/emacs-modes/*-generated.nix linguist-generated
