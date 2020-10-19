From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] konquest: expose kdeApplication
Date: Mon, 19 Oct 2020 04:57:23 +0000
Message-ID: <101050.patch.15c726eb927f@nixpkgs.nixlore.dev>
In-Reply-To: <101050@nixpkgs.nixlore.dev>
References: <101050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101050/commits/15c726eb927ff3a322cfa8f67dc82246253dcd5d
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2fa3e2ce7d33..ae05c66fe248 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -21371,7 +21371,7 @@ in
           klettres klines
           kmag kmines kmix kmplot
           knavalbattle knetwalk knights
-          kollision kolourpaint kompare konsole
+          kollision kolourpaint kompare konsole konquest
           krdc kreversi krfb
           kshisen ksquares ksystemlog
           kteatime ktimer ktouch kturtle
