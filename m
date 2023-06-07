From: "meppu" <meppu@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] erlang: 25.3.2.1 -> 25.3.2.2
Date: Wed, 07 Jun 2023 21:41:58 +0000
Message-ID: <236526.patch.14a49fc9ff1d@nixpkgs.nixlore.dev>
In-Reply-To: <236526@nixpkgs.nixlore.dev>
References: <236526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236526/commits/14a49fc9ff1d9587a75a90b6f915453a95ec46e2
X-GitHub-Login: meppu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/erlang/25.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/erlang/25.nix b/pkgs/development/interpreters/erlang/25.nix
index 500995a8a2a3..262c596421fa 100644
--- a/pkgs/development/interpreters/erlang/25.nix
+++ b/pkgs/development/interpreters/erlang/25.nix
@@ -1,6 +1,6 @@
 { mkDerivation }:
 
 mkDerivation {
-  version = "25.3.2.1";
-  sha256 = "4PDK18/tekJHgNGECG5hv/HvwvteR+FeN6hlpB9FC9o=";
+  version = "25.3.2.2";
+  sha256 = "sha256-TeDszsF9X4ExnOfP20ujlJpfxKK1zwhHHnPAbSnm/YQ=";
 }
