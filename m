From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers/team-list: add GaetanLepage to jupyter team
Date: Mon, 14 Aug 2023 20:25:13 +0000
Message-ID: <249189.patch.6729fcf0b457@nixpkgs.nixlore.dev>
In-Reply-To: <249189@nixpkgs.nixlore.dev>
References: <249189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249189/commits/6729fcf0b457bed77bdae316392eff7f1a03218e
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/team-list.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 7d6df479d6ed..859eaf9e60a7 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -413,6 +413,7 @@ with lib.maintainers; {
 
   jupyter = {
     members = [
+      GaetanLepage
       natsukium
     ];
     scope = "Maintain Jupyter and related packages.";
