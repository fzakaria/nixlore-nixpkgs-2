From: "sternenseemann" <0rpkxez4ksa01gb3typccl0i@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/87] CODEOWNERS: notify for haskell specific tests
Date: Mon, 03 May 2021 21:38:51 +0000
Message-ID: <121627.patch.598adfc53ca3@nixpkgs.nixlore.dev>
In-Reply-To: <121627@nixpkgs.nixlore.dev>
References: <121627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121627/commits/598adfc53ca39e05b4bb51bcdd508abef1fdaf97
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/CODEOWNERS | 1 +
 1 file changed, 1 insertion(+)

diff --git a/.github/CODEOWNERS b/.github/CODEOWNERS
index fc116b32d5f3..8c971b3921dd 100644
--- a/.github/CODEOWNERS
+++ b/.github/CODEOWNERS
@@ -84,6 +84,7 @@
 /pkgs/development/haskell-modules/default.nix	      @cdepillabout @sternenseemann
 /pkgs/development/haskell-modules/generic-builder.nix @cdepillabout @sternenseemann
 /pkgs/development/haskell-modules/hoogle.nix	      @cdepillabout @sternenseemann
+/pkgs/test/haskell	@cdepillabout @sternenseemann
 
 # Perl
 /pkgs/development/interpreters/perl @volth @stigtsp
