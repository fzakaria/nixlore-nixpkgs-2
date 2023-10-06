From: "Mohammed Naser" <mnaser@vexxhost.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openvswitch-lts: 2.17.6 -> 2.17.7
Date: Fri, 06 Oct 2023 22:30:21 +0000
Message-ID: <259469.patch.567e956865d5@nixpkgs.nixlore.dev>
In-Reply-To: <259469@nixpkgs.nixlore.dev>
References: <259469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259469/commits/567e956865d52f73e3b421d36e5d3c5cb1dcd867
X-GitHub-Login: mnaser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/openvswitch/lts.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/openvswitch/lts.nix b/pkgs/os-specific/linux/openvswitch/lts.nix
index 9fb9977c2017..12cf3791cad7 100644
--- a/pkgs/os-specific/linux/openvswitch/lts.nix
+++ b/pkgs/os-specific/linux/openvswitch/lts.nix
@@ -1,4 +1,4 @@
 import ./generic.nix {
-  version = "2.17.6";
-  hash = "sha256-dNqvK+c0iuXdQBe6RbjaxlNB8Vn0+0paecVC/tQQENk=";
+  version = "2.17.7";
+  hash = "sha256-w8bKjjSS6liMKc7/uWlMZm/euTbeW/0a0JFsUgJ4s4U=";
 }
