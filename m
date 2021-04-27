From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] terraform: remove peterhoeg as maintainer
Date: Tue, 27 Apr 2021 13:45:11 +0000
Message-ID: <120866.patch.67a6549f8eaa@nixpkgs.nixlore.dev>
In-Reply-To: <120866@nixpkgs.nixlore.dev>
References: <120866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120866/commits/67a6549f8eaae0eb6f90a13a0190ff63af9ae097
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/120786#issuecomment-827406640
---
 pkgs/applications/networking/cluster/terraform/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/networking/cluster/terraform/default.nix b/pkgs/applications/networking/cluster/terraform/default.nix
index f078c87aef22..754dac6a9364 100644
--- a/pkgs/applications/networking/cluster/terraform/default.nix
+++ b/pkgs/applications/networking/cluster/terraform/default.nix
@@ -49,7 +49,6 @@ let
           babariviere
           kalbasit
           marsam
-          peterhoeg
           timstott
           zimbatm
         ];
