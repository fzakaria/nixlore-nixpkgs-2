From: "Valentin Gagarin" <valentin.gagarin@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update doc/builders/images/portableservice.section.md
Date: Mon, 26 Sep 2022 18:56:53 +0000
Message-ID: <193081.patch.ee3721e16d1f@nixpkgs.nixlore.dev>
In-Reply-To: <193081@nixpkgs.nixlore.dev>
References: <193081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193081/commits/ee3721e16d1fabb026590a7009e11e35a050562d
X-GitHub-Login: gdamjan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/builders/images/portableservice.section.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/doc/builders/images/portableservice.section.md b/doc/builders/images/portableservice.section.md
index d811f89024c9..1d23cafeefcf 100644
--- a/doc/builders/images/portableservice.section.md
+++ b/doc/builders/images/portableservice.section.md
@@ -1,6 +1,6 @@
 # pkgs.portableService {#sec-pkgs-portableService}
 
-`pkgs.portableService` is a function to create _"portable service images"_,
+`pkgs.portableService` is a function to create _portable service images_,
 as read-only, immutable, `squashfs` archives.
 
 systemd supports a concept of [Portable Services](https://systemd.io/PORTABLE_SERVICES/).
