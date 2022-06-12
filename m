From: "Alex Martens" <alex@thinglab.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.github.vscode-pull-request-github: 0.37.2022030309 -> 0.45.2022060915
Date: Sun, 12 Jun 2022 23:08:22 +0000
Message-ID: <177446.patch.f8fe2b213442@nixpkgs.nixlore.dev>
In-Reply-To: <177446@nixpkgs.nixlore.dev>
References: <177446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177446/commits/f8fe2b213442737054366a7df0e1e138c345fc53
X-GitHub-Login: newAM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vscode/extensions/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index aae268df3f54..4b67e94bb07f 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -1110,8 +1110,8 @@ let
           mktplcRef = {
             name = "vscode-pull-request-github";
             publisher = "github";
-            version = "0.37.2022030309";
-            sha256 = "1icmg2ssdkxvwp8mn8zzakwn42hrdglsdgfnaf8va4vd9mqixl1v";
+            version = "0.45.2022060915";
+            sha256 = "081fvpv513491i3iq1qdsf01jkxyxzm3l7lj04lq3xmhr48smmp3";
           };
           meta = { license = lib.licenses.mit; };
         };
