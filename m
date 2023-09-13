From: "nicoo" <nicoo@mur.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fetchDebianPatch: Add nicoo to CODEOWNERS
Date: Wed, 13 Sep 2023 11:14:38 +0000
Message-ID: <254931.patch.24bd170e918d@nixpkgs.nixlore.dev>
In-Reply-To: <254931@nixpkgs.nixlore.dev>
References: <254931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254931/commits/24bd170e918d1b16d8184c6737407edd0b2e08c0
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/CODEOWNERS | 1 +
 1 file changed, 1 insertion(+)

diff --git a/.github/CODEOWNERS b/.github/CODEOWNERS
index 8bea23cd6f8e..ca4a4e4a531e 100644
--- a/.github/CODEOWNERS
+++ b/.github/CODEOWNERS
@@ -56,6 +56,7 @@
 /.github/workflows/check-by-name.nix @infinisil
 
 # Nixpkgs build-support
+/pkgs/build-support/fetchdebianpatch @nbraud
 /pkgs/build-support/writers @lassulus @Profpatsch
 
 # Nixpkgs make-disk-image
