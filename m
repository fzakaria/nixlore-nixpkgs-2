From: "Patrick Hilhorst" <git@hilhorst.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] maintainers/teams: add ericson2314 to gcc
Date: Thu, 29 Apr 2021 08:07:45 +0000
Message-ID: <121135.patch.841cee208f9a@nixpkgs.nixlore.dev>
In-Reply-To: <121135@nixpkgs.nixlore.dev>
References: <121135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121135/commits/841cee208f9a089f963e784ae1c69d4e0913e149
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/team-list.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 75c2605a22f8..ab05ab7a5b23 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -82,6 +82,7 @@ with lib.maintainers; {
     members = [
       synthetica
       vcunat
+      ericson2314
     ];
     scope = "Maintain GCC (GNU Compiler Collection) compilers";
   };
