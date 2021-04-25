From: "jupblb" <mpkielbowicz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update vim-clap cargoSha256
Date: Sun, 25 Apr 2021 19:21:04 +0000
Message-ID: <120629.patch.d61fc4c2a3ce@nixpkgs.nixlore.dev>
In-Reply-To: <120629@nixpkgs.nixlore.dev>
References: <120629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120629/commits/d61fc4c2a3cef14b3b945b125dbafcf1c3e5461c
X-GitHub-Login: jupblb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/vim-plugins/overrides.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/misc/vim-plugins/overrides.nix b/pkgs/misc/vim-plugins/overrides.nix
index a9f2243adabc..3cc8620a89c3 100644
--- a/pkgs/misc/vim-plugins/overrides.nix
+++ b/pkgs/misc/vim-plugins/overrides.nix
@@ -605,7 +605,7 @@ self: super: {
             libiconv
           ];
 
-          cargoSha256 = "25UkYKhlGmlDg4fz1jZHjpQn5s4k5FKlFK0MU8YM5SE=";
+          cargoSha256 = "1c8bwvwd23d7c3bk1ky1i8xgfz10dr8nqqcvp20g8rldjl8p2r08";
         };
       in
       ''
