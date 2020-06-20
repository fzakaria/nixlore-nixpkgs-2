From: "Alberto Berti" <alberto@metapensiero.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 064/100] Fix typo
Date: Sat, 20 Jun 2020 11:11:40 +0000
Message-ID: <91160.patch.a3210f1d6bf3@nixpkgs.nixlore.dev>
In-Reply-To: <91160@nixpkgs.nixlore.dev>
References: <91160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91160/commits/a3210f1d6bf3fda69c6c190fa899699d9999d2fb
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lenovo/thinkpad/x1/6th-gen/QHD/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lenovo/thinkpad/x1/6th-gen/QHD/default.nix b/lenovo/thinkpad/x1/6th-gen/QHD/default.nix
index 257b9a0cee24..599e1e5f2d94 100644
--- a/lenovo/thinkpad/x1/6th-gen/QHD/default.nix
+++ b/lenovo/thinkpad/x1/6th-gen/QHD/default.nix
@@ -16,7 +16,7 @@
     GDK_DPI_SCALE= lib.mkDefault "0.5";
   };
   # Enable readable font on console. The example configuration that
-  # foollows is taliored towards western languages. To see how to
+  # follows is taliored towards western languages. To see how to
   # configure the font download the source tarball from
   # http://terminus-font.sourceforge.net/ and read the README file on
   # the root dir
