From: =?utf-8?q?Jo=C3=A3o_Figueira?= <jmc.figueira@campus.fct.unl.pt>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] maintainers: fixed formatting of maintainer entry for jmc-figueira
Date: Sat, 22 Jan 2022 00:51:26 +0000
Message-ID: <156112.patch.29dd066a556a@nixpkgs.nixlore.dev>
In-Reply-To: <156112@nixpkgs.nixlore.dev>
References: <156112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156112/commits/29dd066a556a86d608d72e0d14d964a1439fea7a
X-GitHub-Login: jmc-figueira
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 maintainers/maintainer-list.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index b7a9fbe11ce7..abdb8d973ab8 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -5715,13 +5715,11 @@
     githubId = 6634716;
     name = "João Figueira";
     keys = [
-
       # GitHub signing key
       {
         longkeyid = "rsa4096/0xDC7AE56AE98E02D7";
         fingerprint = "EC08 7AA3 DEAD A972 F015  6371 DC7A E56A E98E 02D7";
       }
-
       # Email encryption
       {
         longkeyid = "ed25519/0x197F9A632D139E30";
