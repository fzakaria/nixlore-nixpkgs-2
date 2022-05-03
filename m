From: "Ari Becker" <ari-becker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Remove whitespace
Date: Tue, 03 May 2022 06:25:04 +0000
Message-ID: <171356.patch.09046b11ceda@nixpkgs.nixlore.dev>
In-Reply-To: <171356@nixpkgs.nixlore.dev>
References: <171356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171356/commits/09046b11ceda489ec0dd9751fb8ed2fdff7e380a
X-GitHub-Login: ari-becker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/android-studio/common.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/android-studio/common.nix b/pkgs/applications/editors/android-studio/common.nix
index 2b469eafa767..5a870453d215 100644
--- a/pkgs/applications/editors/android-studio/common.nix
+++ b/pkgs/applications/editors/android-studio/common.nix
@@ -115,7 +115,7 @@ let
           libXi
           libXrender
           libXtst
-          
+
           # No crash, but attempted to load at startup
           e2fsprogs
 
