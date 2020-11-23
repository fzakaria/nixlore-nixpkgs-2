From: "sevenfourk" <sevenfourk@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] terraform-providers.aws: 2.65.0 -> 3.16.0
Date: Mon, 23 Nov 2020 08:23:09 +0000
Message-ID: <104656.patch.a7db7e653e40@nixpkgs.nixlore.dev>
In-Reply-To: <104656@nixpkgs.nixlore.dev>
References: <104656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104656/commits/a7db7e653e4031347cf2a0727677bc25dfb2a11d
X-GitHub-Login: ivankovnatsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/cluster/terraform-providers/providers.json | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/networking/cluster/terraform-providers/providers.json b/pkgs/applications/networking/cluster/terraform-providers/providers.json
index a31df93c1efd..eb540e666d07 100644
--- a/pkgs/applications/networking/cluster/terraform-providers/providers.json
+++ b/pkgs/applications/networking/cluster/terraform-providers/providers.json
@@ -66,12 +66,12 @@
     "version": "2.14.1"
   },
   "aws": {
-    "owner": "terraform-providers",
+    "owner": "hashicorp",
     "provider-source-address": "registry.terraform.io/hashicorp/aws",
     "repo": "terraform-provider-aws",
-    "rev": "v2.65.0",
-    "sha256": "005vs1qd6payicxldc9lr4w6kzr58xw9b930j52g1q7hlddl5mbb",
-    "version": "2.65.0"
+    "rev": "v3.16.0",
+    "sha256": "0r8d3388gjailrwpj6l7n9ii5wjh31ljbxwyhdbai3bmpshvb0bl",
+    "version": "3.16.0"
   },
   "azuread": {
     "owner": "terraform-providers",
