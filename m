From: "Geoffrey Huntley" <ghuntley@ghuntley.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] update gitsha
Date: Fri, 02 Dec 2022 15:19:12 +0000
Message-ID: <204127.patch.61968daf3ff9@nixpkgs.nixlore.dev>
In-Reply-To: <204127@nixpkgs.nixlore.dev>
References: <204127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204127/commits/61968daf3ff920ec37c07ee7b12a0f00dd415289
X-GitHub-Login: ghuntley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/vector/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/vector/default.nix b/pkgs/tools/misc/vector/default.nix
index 26ff827eb552..dab2ec9229b2 100644
--- a/pkgs/tools/misc/vector/default.nix
+++ b/pkgs/tools/misc/vector/default.nix
@@ -41,7 +41,7 @@ rustPlatform.buildRustPackage {
     owner = "vectordotdev";
     repo = pname;
     rev = "v${version}";
-    hash = "sha256-7iYiSO966o0M9M0ijGCpuRVRgus+tURLBN9S5lPDRb8=";
+    hash = "sha256-0c0bbqp6k4nirw347r54sp9mpsfyzyvb7v47rrs6wmy0nxlmaj42";
   };
 
   cargoHash = "sha256:1ih47596l9knag7bsk48za0fmrcyzi6l0jyss1hdfp9wd2g9x59p";
