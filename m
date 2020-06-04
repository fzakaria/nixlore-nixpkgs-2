From: "Eelco Dolstra" <edolstra@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Bump minver.nix to 2.2
Date: Thu, 04 Jun 2020 11:44:56 +0000
Message-ID: <89476.patch.8f9e4bef4c95@nixpkgs.nixlore.dev>
In-Reply-To: <89476@nixpkgs.nixlore.dev>
References: <89476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89476/commits/8f9e4bef4c95f057b09cf5914933834c2277dc60
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note: NixOS 19.03 had Nix 2.2 and 19.09 had 2.3.
---
 lib/minver.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/minver.nix b/lib/minver.nix
index fee6b65a2447..86391bcd69e0 100644
--- a/lib/minver.nix
+++ b/lib/minver.nix
@@ -1,2 +1,2 @@
 # Expose the minimum required version for evaluating Nixpkgs
-"2.0"
+"2.2"
