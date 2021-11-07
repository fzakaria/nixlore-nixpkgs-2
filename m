From: "Valentin Gagarin" <valentin.gagarin@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update nixos/doc/manual/configuration/customizing-packages.section.md
Date: Sun, 07 Nov 2021 20:54:32 +0000
Message-ID: <145011.patch.b049dd2bb29d@nixpkgs.nixlore.dev>
In-Reply-To: <145011@nixpkgs.nixlore.dev>
References: <145011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145011/commits/b049dd2bb29d8a553106dde783eabfb8bd775728
X-GitHub-Login: x10an14
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/configuration/customizing-packages.section.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/doc/manual/configuration/customizing-packages.section.md b/nixos/doc/manual/configuration/customizing-packages.section.md
index fe1238e4d4bd..709a07b09cea 100644
--- a/nixos/doc/manual/configuration/customizing-packages.section.md
+++ b/nixos/doc/manual/configuration/customizing-packages.section.md
@@ -15,8 +15,8 @@ configuration options.
 ::: {.note}
 Alternatively, many packages come with extensions one might add.
 Examples include:
-- [`python310Packages.requests`](https://search.nixos.org/packages/query=python310Packages.requests)
 - [`passExtensions.pass-otp`](https://search.nixos.org/packages/query=passExtensions.pass-otp)
+- [`python310Packages.requests`](https://search.nixos.org/packages/query=python310Packages.requests)
 
 You can use them like this:
 ```nix
