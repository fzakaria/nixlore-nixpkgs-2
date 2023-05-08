From: "fetsorn" <fetsorn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdevelop: fix typo
Date: Mon, 08 May 2023 16:33:06 +0000
Message-ID: <230727.patch.1b0067e88fa0@nixpkgs.nixlore.dev>
In-Reply-To: <230727@nixpkgs.nixlore.dev>
References: <230727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230727/commits/1b0067e88fa0f2dee5bac81cb4ae5f520b58dcf8
X-GitHub-Login: fetsorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

"programing" -> "programming"
---
 pkgs/applications/kde/kdevelop/kdevelop.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/kde/kdevelop/kdevelop.nix b/pkgs/applications/kde/kdevelop/kdevelop.nix
index 1d34e01813b0..c5e3fcf6b2f8 100644
--- a/pkgs/applications/kde/kdevelop/kdevelop.nix
+++ b/pkgs/applications/kde/kdevelop/kdevelop.nix
@@ -62,7 +62,7 @@ mkDerivation rec {
         A free, opensource IDE (Integrated Development Environment)
         for MS Windows, Mac OsX, Linux, Solaris and FreeBSD. It is a
         feature-full, plugin extendable IDE for C/C++ and other
-        programing languages. It is based on KDevPlatform, KDE and Qt
+        programming languages. It is based on KDevPlatform, KDE and Qt
         libraries and is under development since 1998.
       '';
     homepage = "https://www.kdevelop.org";
