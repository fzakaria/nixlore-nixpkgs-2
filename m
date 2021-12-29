From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] klettres: update homepage
Date: Wed, 29 Dec 2021 06:09:58 +0000
Message-ID: <152561.patch.982890ee94ba@nixpkgs.nixlore.dev>
In-Reply-To: <152561@nixpkgs.nixlore.dev>
References: <152561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152561/commits/982890ee94ba305a21562ab22a037a67ec9a9801
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 1b8c414047eb24d86d9b87b8d824732bb33a73df)
---
 pkgs/applications/kde/klettres.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/kde/klettres.nix b/pkgs/applications/kde/klettres.nix
index ca63c4f456e1..a87090a794b5 100644
--- a/pkgs/applications/kde/klettres.nix
+++ b/pkgs/applications/kde/klettres.nix
@@ -3,7 +3,7 @@
 mkDerivation {
   pname = "klettres";
   meta = with lib; {
-    homepage = "https://kde.org/applications/en/utilities/org.kde.klettres";
+    homepage = "https://invent.kde.org/education/klettres";
     description = "An application specially designed to help the user to learn an alphabet";
     maintainers = with maintainers; [ freezeboy ];
     license = licenses.gpl2Plus;
