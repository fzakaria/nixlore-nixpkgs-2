From: "Aaron Binford" <aaronbinford@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] add editorconfig
Date: Tue, 30 May 2023 14:54:47 +0000
Message-ID: <235013.patch.6d1cd33daacf@nixpkgs.nixlore.dev>
In-Reply-To: <235013@nixpkgs.nixlore.dev>
References: <235013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235013/commits/6d1cd33daacf96ff26576669e355adcda6b3c499
X-GitHub-Login: MisterToolbox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/cctv-viewer/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/video/cctv-viewer/default.nix b/pkgs/applications/video/cctv-viewer/default.nix
index b9a85c9f8bf9..2762706de892 100644
--- a/pkgs/applications/video/cctv-viewer/default.nix
+++ b/pkgs/applications/video/cctv-viewer/default.nix
@@ -63,4 +63,4 @@ stdenv.mkDerivation rec {
     maintainers = with maintainers; [ toolbox ];
     platforms = platforms.linux;
   };
-}
\ No newline at end of file
+}
