From: "Daniel Olsen" <daniel.olsen99@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] maintainers/teams: Add dandellion to matrix team
Date: Thu, 24 Jun 2021 22:12:53 +0000
Message-ID: <128048.patch.44a982a00657@nixpkgs.nixlore.dev>
In-Reply-To: <128048@nixpkgs.nixlore.dev>
References: <128048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128048/commits/44a982a00657ffd7997fd69100c49186d429ce6c
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/team-list.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 1cfbe7b4b825..ab42a99486aa 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -161,6 +161,7 @@ with lib.maintainers; {
       ekleog
       ralith
       mjlbach
+      dandellion
     ];
     scope = "Maintain the ecosystem around Matrix, a decentralized messenger.";
   };
