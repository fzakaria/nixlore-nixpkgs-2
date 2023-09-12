From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] terraform: remove marsam from maintainers
Date: Tue, 12 Sep 2023 05:26:23 +0000
Message-ID: <254672.patch.e99506e3690c@nixpkgs.nixlore.dev>
In-Reply-To: <254672@nixpkgs.nixlore.dev>
References: <254672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254672/commits/e99506e3690c7457ec0ffc3acfbbf9ed058288bb
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Having too many maintainers prevents Ofborg of adding PR reviewers.
---
 pkgs/applications/networking/cluster/terraform/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/networking/cluster/terraform/default.nix b/pkgs/applications/networking/cluster/terraform/default.nix
index ce75218385ba..95f5140b5047 100644
--- a/pkgs/applications/networking/cluster/terraform/default.nix
+++ b/pkgs/applications/networking/cluster/terraform/default.nix
@@ -58,7 +58,6 @@ let
           Chili-Man
           babariviere
           kalbasit
-          marsam
           maxeaubrey
           timstott
           zimbatm
