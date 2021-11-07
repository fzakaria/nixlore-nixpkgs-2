From: "Valentin Gagarin" <valentin.gagarin@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Update nixos/doc/manual/configuration/customizing-packages.section.md
Date: Sun, 07 Nov 2021 20:54:31 +0000
Message-ID: <145011.patch.58b77785a4ec@nixpkgs.nixlore.dev>
In-Reply-To: <145011@nixpkgs.nixlore.dev>
References: <145011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145011/commits/58b77785a4ec2e5103a970220630fc7fe573f2a9
X-GitHub-Login: x10an14
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/configuration/customizing-packages.section.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/doc/manual/configuration/customizing-packages.section.md b/nixos/doc/manual/configuration/customizing-packages.section.md
index 3223a908d410..fe1238e4d4bd 100644
--- a/nixos/doc/manual/configuration/customizing-packages.section.md
+++ b/nixos/doc/manual/configuration/customizing-packages.section.md
@@ -13,7 +13,7 @@ configuration options.
 :::
 
 ::: {.note}
-However, many packages in the `nix` store come with extensions one might add.
+Alternatively, many packages come with extensions one might add.
 Examples include:
 - [`python310Packages.requests`](https://search.nixos.org/packages/query=python310Packages.requests)
 - [`passExtensions.pass-otp`](https://search.nixos.org/packages/query=passExtensions.pass-otp)
