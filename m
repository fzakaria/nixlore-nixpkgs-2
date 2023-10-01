From: "francescoDeSimone" <francesco.desimone@canonical.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] add hash for wtf
Date: Sun, 01 Oct 2023 13:48:51 +0000
Message-ID: <258406.patch.56ede895ba3b@nixpkgs.nixlore.dev>
In-Reply-To: <258406@nixpkgs.nixlore.dev>
References: <258406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258406/commits/56ede895ba3b9d05952bf52a81928ac21b507a3f
X-GitHub-Login: FrancescoDeSimone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/generated.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index 356a7b45fabb..72cd134438fd 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -15799,7 +15799,7 @@ final: prev:
       owner = "piersolenski";
       repo = "wtf.nvim";
       rev = "3247bf923e93fb0b65920beb60b10778461d1234";
-      sha256 = "";
+      sha256 = "0505aybxfhf0kagyf2x4g08l9bh4ykxk859y7zci6n4dw8sqxgnf";
     };
     meta.homepage = "https://github.com/piersolenski/wtf.nvim/";
   };
