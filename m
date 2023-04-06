From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] texinfo: 7.0.2 -> 7.0.3
Date: Thu, 06 Apr 2023 07:16:24 +0000
Message-ID: <224959.patch.ddc71a003e48@nixpkgs.nixlore.dev>
In-Reply-To: <224959@nixpkgs.nixlore.dev>
References: <224959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224959/commits/ddc71a003e485f3e78eafbd514a83e14fe4d0fe8
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: https://lists.gnu.org/archive/html/bug-texinfo/2023-03/msg00087.html
---
 pkgs/development/tools/misc/texinfo/7.0.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/misc/texinfo/7.0.nix b/pkgs/development/tools/misc/texinfo/7.0.nix
index b92b923ddcd1..01788f40d78d 100644
--- a/pkgs/development/tools/misc/texinfo/7.0.nix
+++ b/pkgs/development/tools/misc/texinfo/7.0.nix
@@ -1,4 +1,4 @@
 import ./common.nix {
-  version = "7.0.2";
-  sha256 = "sha256-8hHsMmE4PhqJ5FVak7nQF/6Ae5w5kvst/0hx2ubaVK0=";
+  version = "7.0.3";
+  sha256 = "sha256-dLQg0J1/Uo6E+XqjMPDdaamKYFPnpOAXZ+7RFQOIB78=";
 }
