From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/41] remove longkeyid, because of c8cebff38b598a84466c387f694133585bba1a85
Date: Mon, 20 Jun 2022 12:25:36 +0000
Message-ID: <178320.patch.9a5f4ec20128@nixpkgs.nixlore.dev>
In-Reply-To: <178320@nixpkgs.nixlore.dev>
References: <178320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178320/commits/9a5f4ec20128b9e8868b4709bf51d291538b555a
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 629e2be423a1..bdc74813d44c 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -704,7 +704,6 @@
     github = "a-m-joseph";
     githubId = 54836058;
     keys = [{
-      longkeyid = "rsa3072/0xE70247B64C13EEBE";
       fingerprint = "AD25 6548 09B0 F2A5 D246  1AFF E702 47B6 4C13 EEBE";
     }];
   };
