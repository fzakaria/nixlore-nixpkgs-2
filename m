From: "Giang Nguyen" <giang.nghg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] Add final newline
Date: Wed, 27 Oct 2021 01:59:04 +0000
Message-ID: <143066.patch.bf22e87757e2@nixpkgs.nixlore.dev>
In-Reply-To: <143066@nixpkgs.nixlore.dev>
References: <143066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143066/commits/bf22e87757e2027b67ccbfa11ac38e3820de81a9
X-GitHub-Login: giang-nghg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/biology/jellyfish/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/science/biology/jellyfish/default.nix b/pkgs/applications/science/biology/jellyfish/default.nix
index 322604768416..8c0346980697 100644
--- a/pkgs/applications/science/biology/jellyfish/default.nix
+++ b/pkgs/applications/science/biology/jellyfish/default.nix
@@ -28,4 +28,4 @@ stdenv.mkDerivation rec {
         maintainers = [ maintainers.giang ];
         platforms = platforms.linux;
     };
-}
\ No newline at end of file
+}
