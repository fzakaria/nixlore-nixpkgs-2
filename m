From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/development/python-modules/remarshal/default.nix
Date: Fri, 27 Aug 2021 11:17:14 +0000
Message-ID: <135897.patch.a42f5a0a9f6c@nixpkgs.nixlore.dev>
In-Reply-To: <135897@nixpkgs.nixlore.dev>
References: <135897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135897/commits/a42f5a0a9f6cc2dc493d7e611bc4234add92d467
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/remarshal/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/remarshal/default.nix b/pkgs/development/python-modules/remarshal/default.nix
index 3a3580488957..90024e732576 100644
--- a/pkgs/development/python-modules/remarshal/default.nix
+++ b/pkgs/development/python-modules/remarshal/default.nix
@@ -1,5 +1,4 @@
 { lib, buildPythonApplication, fetchPypi
-
 , cbor2
 , python-dateutil
 , pyyaml
