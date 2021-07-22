From: "MayNiklas" <info@niklas-steffen.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] plex: add MayNiklas to maintainers
Date: Thu, 22 Jul 2021 16:43:07 +0000
Message-ID: <131114.patch.957ed5bcaee3@nixpkgs.nixlore.dev>
In-Reply-To: <131114@nixpkgs.nixlore.dev>
References: <131114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131114/commits/957ed5bcaee34416117c286d4be081c2dcccaa91
X-GitHub-Login: MayNiklas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/plex/raw.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/plex/raw.nix b/pkgs/servers/plex/raw.nix
index feab959a2df9..1d527fb203c1 100644
--- a/pkgs/servers/plex/raw.nix
+++ b/pkgs/servers/plex/raw.nix
@@ -88,6 +88,7 @@ stdenv.mkDerivation rec {
       pjones
       thoughtpolice
       maxeaubrey
+      MayNiklas
     ];
     description = "Media library streaming server";
     longDescription = ''
