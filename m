From: "realweezerfan93" <aidendscheller@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] bruh...
Date: Tue, 07 Mar 2023 00:22:32 +0000
Message-ID: <219905.patch.cf3b745e67ca@nixpkgs.nixlore.dev>
In-Reply-To: <219905@nixpkgs.nixlore.dev>
References: <219905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219905/commits/cf3b745e67ca2826341a53daca7f1d016728be0a
X-GitHub-Login: rwf93
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/masscan/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/security/masscan/default.nix b/pkgs/tools/security/masscan/default.nix
index 3d80317d2abe..0afba8b55d63 100644
--- a/pkgs/tools/security/masscan/default.nix
+++ b/pkgs/tools/security/masscan/default.nix
@@ -57,4 +57,4 @@ stdenv.mkDerivation rec {
     platforms = platforms.unix;
     maintainers = with maintainers; [ rnhmjoj ];
   };
-}
\ No newline at end of file
+}
