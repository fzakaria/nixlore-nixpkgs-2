From: "Johannes Arnold" <johannes.arnold@stud.uni-hannover.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] octoprint.python.pkgs.octoprint-dashboard: update maintainer
Date: Mon, 28 Sep 2020 14:00:03 +0000
Message-ID: <99010.patch.1d1960b78306@nixpkgs.nixlore.dev>
In-Reply-To: <99010@nixpkgs.nixlore.dev>
References: <99010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99010/commits/1d1960b783067a5c922d4205293c4e1bb6b28e7b
X-GitHub-Login: j0hax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/octoprint/plugins.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/octoprint/plugins.nix b/pkgs/applications/misc/octoprint/plugins.nix
index ddf68b6f7c38..ae16210c770c 100644
--- a/pkgs/applications/misc/octoprint/plugins.nix
+++ b/pkgs/applications/misc/octoprint/plugins.nix
@@ -277,7 +277,7 @@ in {
     version = "1.13.0";
 
     src = fetchFromGitHub {
-      owner = "StefanCohen";
+      owner = "j7126";
       repo = pname;
       rev = version;
       sha256 = "1879l05gkkryvhxkmhr3xvd10d4m7i0cr3jk1gdcv47xwyr6q9pf";
