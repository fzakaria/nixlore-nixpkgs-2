From: "BrinkOfBailout" <brinkofbailout@i2pmail.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/11] nixos/keyoxide-web: Changed option description to markdown format
Date: Sat, 12 Nov 2022 21:28:57 +0000
Message-ID: <200941.patch.604abfd7e780@nixpkgs.nixlore.dev>
In-Reply-To: <200941@nixpkgs.nixlore.dev>
References: <200941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200941/commits/604abfd7e78086d6a44c05d264354af1273a7877
X-GitHub-Login: brinkofbailout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/web-apps/keyoxide-web/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/web-apps/keyoxide-web/default.nix b/pkgs/servers/web-apps/keyoxide-web/default.nix
index 6b2a8ef22610..9990a39c4187 100644
--- a/pkgs/servers/web-apps/keyoxide-web/default.nix
+++ b/pkgs/servers/web-apps/keyoxide-web/default.nix
@@ -67,7 +67,7 @@ in
       homepage = "https://keyoxide.org";
       description = "A modern, secure and decentralized platform to prove your online identity.";
       license = licenses.agpl3Only;
-      maintainers = with maintainers; [ brinkofbailout ];
+      maintainers = with maintainers; [ BrinkOfBailout ];
     };
   }
 
