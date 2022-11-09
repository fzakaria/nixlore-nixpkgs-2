From: "Ricardo Steijn" <ricardo.steijn97@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python310Packages.junitparser: format
Date: Wed, 09 Nov 2022 22:40:57 +0000
Message-ID: <200443.patch.a1181eb6a6df@nixpkgs.nixlore.dev>
In-Reply-To: <200443@nixpkgs.nixlore.dev>
References: <200443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200443/commits/a1181eb6a6dff983fe98ce3353d1b805dab52365
X-GitHub-Login: RicArch97
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/junitparser/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/junitparser/default.nix b/pkgs/development/python-modules/junitparser/default.nix
index 0fa8e85b9142..4ea17b6a5fed 100644
--- a/pkgs/development/python-modules/junitparser/default.nix
+++ b/pkgs/development/python-modules/junitparser/default.nix
@@ -24,4 +24,4 @@ buildPythonPackage rec {
     homepage = "https://github.com/weiwei/junitparser";
     maintainers = with maintainers; [ multun ];
   };
-}
\ No newline at end of file
+}
