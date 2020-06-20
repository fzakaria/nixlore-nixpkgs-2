From: "Ben Ford" <ben@perurbis.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 059/100] Add a link to the other forum thread I found
Date: Sat, 20 Jun 2020 11:11:35 +0000
Message-ID: <91160.patch.8b463a3ca2c5@nixpkgs.nixlore.dev>
In-Reply-To: <91160@nixpkgs.nixlore.dev>
References: <91160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91160/commits/8b463a3ca2c55033e3d28a4739af4ddd244f7f8b
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 dell/xps/15-9550/README.wiki | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/dell/xps/15-9550/README.wiki b/dell/xps/15-9550/README.wiki
index a4adf68e98b7..c0e9158a883e 100644
--- a/dell/xps/15-9550/README.wiki
+++ b/dell/xps/15-9550/README.wiki
@@ -49,4 +49,4 @@ TL;DR I added this line:
 boot.kernelParams = [ "acpi_rev_override=1" "pcie_aspm=off" "nouveau.modeset=0" ];
 ```
 
-
+Some more detail about the problem can be found here: https://bbs.archlinux.org/viewtopic.php?id=223056
