From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/64] python310Packages.et_xmlfile: update homepage
Date: Sun, 09 Apr 2023 21:36:10 +0000
Message-ID: <225505.patch.79e23db4ab2c@nixpkgs.nixlore.dev>
In-Reply-To: <225505@nixpkgs.nixlore.dev>
References: <225505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225505/commits/79e23db4ab2c09cb6fc78a9916a55e0fbdfda70a
X-GitHub-Login: transgirllucy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/et_xmlfile/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/et_xmlfile/default.nix b/pkgs/development/python-modules/et_xmlfile/default.nix
index 5d4b5e2ec61d..0d04e264c389 100644
--- a/pkgs/development/python-modules/et_xmlfile/default.nix
+++ b/pkgs/development/python-modules/et_xmlfile/default.nix
@@ -41,7 +41,7 @@ buildPythonPackage rec {
       The code was written by Elias Rabel as part of the Python
       Düsseldorf openpyxl sprint in September 2014.
     '';
-    homepage = "https://pypi.python.org/pypi/et_xmlfile";
+    homepage = "https://foss.heptapod.net/openpyxl/et_xmlfile";
     license = licenses.mit;
     maintainers = with maintainers; [ ];
   };
