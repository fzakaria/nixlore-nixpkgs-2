From: "Ignacio Tartavull" <tartavull@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Update pkgs/applications/editors/hmm/default.nix
Date: Sun, 18 Sep 2022 18:04:49 +0000
Message-ID: <191826.patch.a8f7d03344bd@nixpkgs.nixlore.dev>
In-Reply-To: <191826@nixpkgs.nixlore.dev>
References: <191826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191826/commits/a8f7d03344bd2e11ca8ba2099391130951e896c6
X-GitHub-Login: tartavull
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Jonathan Ringer <jonringer@users.noreply.github.com>
---
 pkgs/applications/editors/hmm/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/hmm/default.nix b/pkgs/applications/editors/hmm/default.nix
index 8cebf3c51d3c..fa2d514a918e 100644
--- a/pkgs/applications/editors/hmm/default.nix
+++ b/pkgs/applications/editors/hmm/default.nix
@@ -15,7 +15,7 @@ stdenv.mkDerivation rec {
     owner = "nadrad";
     repo = "h-m-m";
     rev = "ecf74433844e5542f78f64f8a79807818743adff";
-    sha256 = "sha256-xxxxvT271ASEk1MFZQ/TPdIsDxbGZUCkde4nmKpVQCU=";
+    sha256 = "sha256-k35xld5VA/IloE0EMTP6MpKUfhdSOk8zEtmA8j1ZWs0=";
   };
   nativeBuildInputs = [ makeWrapper ];
 
