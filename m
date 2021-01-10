From: "Vladyslav Burzakovskyy" <vladislav.burzakovskij@satoshilabs.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] atom: 1.48.0 -> 1.53.0
Date: Sun, 10 Jan 2021 05:31:26 +0000
Message-ID: <108915.patch.b8988e13be29@nixpkgs.nixlore.dev>
In-Reply-To: <108915@nixpkgs.nixlore.dev>
References: <108915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108915/commits/b8988e13be291029c72b76549d70c783856f2dc3
X-GitHub-Login: MrMebelMan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/atom/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/editors/atom/default.nix b/pkgs/applications/editors/atom/default.nix
index 35640965c6fa..d1a148243415 100644
--- a/pkgs/applications/editors/atom/default.nix
+++ b/pkgs/applications/editors/atom/default.nix
@@ -3,14 +3,14 @@
 let
   versions = {
     atom = {
-      version = "1.48.0";
-      sha256 = "1693bxbylf6jhld9bdcr5pigk36wqlbj89praldpz9s96yxig9s1";
+      version = "1.53.0";
+      sha256 = "0bbvnb0nhghx6wj9sgabl38pjwdw2smqf460qwvwxalr9lh9i4fx";
     };
 
     atom-beta = {
-      version = "1.49.0";
+      version = "1.53.0";
       beta = 0;
-      sha256 = "1fr6m4a7shdj3wpn6g4n95cqpkkg2x9srwjf7bqxv9f3d5jb1y33";
+      sha256 = "09gh2xwa915ljpxiwy6gp1fbj38mpa3knx9kxq1rh66g3y6vjcyr";
     };
   };
 
