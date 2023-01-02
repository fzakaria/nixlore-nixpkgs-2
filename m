From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/development/tools/convenient_test_manager/default.nix
Date: Mon, 02 Jan 2023 16:51:16 +0000
Message-ID: <208778.patch.1bfe5dcdc92a@nixpkgs.nixlore.dev>
In-Reply-To: <208778@nixpkgs.nixlore.dev>
References: <208778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208778/commits/1bfe5dcdc92ae8d45bef6f7003d81e8ffe7b017d
X-GitHub-Login: algorithmiker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/convenient_test_manager/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/convenient_test_manager/default.nix b/pkgs/development/tools/convenient_test_manager/default.nix
index dfea5d698615..d24e7190dcd4 100644
--- a/pkgs/development/tools/convenient_test_manager/default.nix
+++ b/pkgs/development/tools/convenient_test_manager/default.nix
@@ -27,7 +27,7 @@ flutter.mkFlutterApp rec {
     categories = [ "Development" ];
   };
 
-  vendorHash = "sha256-0VZizwFlUfvrXLMn5iya2UMLcHhn5GtKaj2zekhqPS0=";
+  vendorHash = "sha256-iR/U2vQQqj95j1XkgW3/u7DQzwQrNmho9M4yLvefb4A=";
 
   nativeBuildInputs = [ copyDesktopItems ];
 
