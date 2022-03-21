From: "Kid" <44045911+kidonng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] apple-sdk: update comment about frameworks version
Date: Mon, 21 Mar 2022 15:07:05 +0000
Message-ID: <165124.patch.7649973a608d@nixpkgs.nixlore.dev>
In-Reply-To: <165124@nixpkgs.nixlore.dev>
References: <165124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165124/commits/7649973a608d5f5136571a3d5eb1e3933bbcc9c6
X-GitHub-Login: kidonng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/darwin/apple-sdk/frameworks.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/darwin/apple-sdk/frameworks.nix b/pkgs/os-specific/darwin/apple-sdk/frameworks.nix
index d3b00e6a6a68..0c70d9bc258f 100644
--- a/pkgs/os-specific/darwin/apple-sdk/frameworks.nix
+++ b/pkgs/os-specific/darwin/apple-sdk/frameworks.nix
@@ -1,4 +1,4 @@
-# Current as of 10.9
+# Current as of 10.12
 # Epic weird knot-tying happening here.
 # TODO: clean up the process for generating this and include it
 
