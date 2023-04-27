From: "0xMRTT" <0xMRTT@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bavarder: fix editorconfig
Date: Thu, 27 Apr 2023 20:03:57 +0000
Message-ID: <228585.patch.5325996348b5@nixpkgs.nixlore.dev>
In-Reply-To: <228585@nixpkgs.nixlore.dev>
References: <228585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228585/commits/5325996348b54abc4ee3361859c65ab1e42e4c07
X-GitHub-Login: 0xMRTT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/baichat-py/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/baichat-py/default.nix b/pkgs/development/python-modules/baichat-py/default.nix
index 421aa4378d32..7a0c33528eca 100644
--- a/pkgs/development/python-modules/baichat-py/default.nix
+++ b/pkgs/development/python-modules/baichat-py/default.nix
@@ -21,4 +21,4 @@ buildPythonPackage rec {
 
   # No tests implemented.
   doCheck = false;
-}
\ No newline at end of file
+}
