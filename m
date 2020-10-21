From: "David Arnold" <dar@xoe.solutions>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] fixup: other tooling
Date: Wed, 21 Oct 2020 01:23:13 +0000
Message-ID: <101228.patch.ea9e195fd425@nixpkgs.nixlore.dev>
In-Reply-To: <101228@nixpkgs.nixlore.dev>
References: <101228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101228/commits/ea9e195fd4256b81cb27883c2f26d10f00763e39
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/R-RYANTM-HELP.md | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/.github/R-RYANTM-HELP.md b/.github/R-RYANTM-HELP.md
index c4b1d0cf4e3d..dee299402758 100644
--- a/.github/R-RYANTM-HELP.md
+++ b/.github/R-RYANTM-HELP.md
@@ -30,7 +30,8 @@ TODO: put examples here for how to add:
 - _0 of 0 passed binary check by having a zero exit code._
 - _0 of 0 passed binary check by having the new version present in output._
 
-_Note, that `nixpkgs-update` doesn’t do anything with [`updateWalker`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/upstream-updater/update-walker.txt)._
+_Note, that `nixpkgs-update` doesn’t do anything with [`updateWalker`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/upstream-updater/update-walker.txt)
+nor does it currently interfere with [other update tooling](https://github.com/ryantm/nixpkgs-update/issues/12)._
 
 ## Useful GithHub Label Queries
 
