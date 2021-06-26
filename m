From: "Daniel Olsen" <daniel.olsen99@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] maintainers/teams: Add dandellion to matrix team
Date: Sat, 26 Jun 2021 01:43:12 +0000
Message-ID: <128162.patch.f2dc3cc2cd3b@nixpkgs.nixlore.dev>
In-Reply-To: <128162@nixpkgs.nixlore.dev>
References: <128162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128162/commits/f2dc3cc2cd3b1ef04380e60cbd851e3c3db82417
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 44a982a00657ffd7997fd69100c49186d429ce6c)
---
 maintainers/team-list.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index a0bbc4d43837..36bb5436f9d9 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -150,6 +150,7 @@ with lib.maintainers; {
       ekleog
       ralith
       mjlbach
+      dandellion
     ];
     scope = "Maintain the ecosystem around Matrix, a decentralized messenger.";
   };
