From: "AndersonTorres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] org-packages 2021-09-06
Date: Tue, 07 Sep 2021 03:09:21 +0000
Message-ID: <136953.patch.45f2cb502b6f@nixpkgs.nixlore.dev>
In-Reply-To: <136953@nixpkgs.nixlore.dev>
References: <136953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136953/commits/45f2cb502b6f476d4dc86df22fa0e218cd4e41f4
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/emacs/elisp-packages/org-generated.nix   | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/org-generated.nix b/pkgs/applications/editors/emacs/elisp-packages/org-generated.nix
index 10c63bc0b887..3eae4bc52ce9 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/org-generated.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/org-generated.nix
@@ -4,10 +4,10 @@
       elpaBuild {
         pname = "org";
         ename = "org";
-        version = "20210823";
+        version = "20210906";
         src = fetchurl {
-          url = "https://orgmode.org/elpa/org-20210823.tar";
-          sha256 = "0yd2ydkkfy9lmlnb0lpsm8ywbk88sq9n4i7dasfzslv7czgccyh7";
+          url = "https://orgmode.org/elpa/org-20210906.tar";
+          sha256 = "04aqniwix4w0iap38dsdskndknhw9k6apkmkrc79yfs3c4jcsszq";
         };
         packageRequires = [];
         meta = {
@@ -19,10 +19,10 @@
       elpaBuild {
         pname = "org-plus-contrib";
         ename = "org-plus-contrib";
-        version = "20210823";
+        version = "20210906";
         src = fetchurl {
-          url = "https://orgmode.org/elpa/org-plus-contrib-20210823.tar";
-          sha256 = "17lyhsi22wg3l3j4k67glvq9p12r3nlc7fs6ka5jr2xrvfypb5aj";
+          url = "https://orgmode.org/elpa/org-plus-contrib-20210906.tar";
+          sha256 = "1v0yy92x8shwp36qfyzmvk8ayz9amkdis967gqacq5jxcyq7mhbn";
         };
         packageRequires = [];
         meta = {
