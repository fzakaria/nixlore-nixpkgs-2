From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers/team-list: add siraben to minimal-bootstrap
Date: Mon, 26 Jun 2023 04:02:15 +0000
Message-ID: <239861.patch.c01687ad3638@nixpkgs.nixlore.dev>
In-Reply-To: <239861@nixpkgs.nixlore.dev>
References: <239861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239861/commits/c01687ad363828bc4bb288c13090c1fe56c32ac6
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/team-list.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 6e699d339860..249d39ef2fde 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -560,6 +560,7 @@ with lib.maintainers; {
       emilytrau
       ericson2314
       jk
+      siraben
     ];
     scope = "Maintain the minimal-bootstrap toolchain and related packages.";
     shortName = "Minimal Bootstrap";
