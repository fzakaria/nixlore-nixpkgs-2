From: "Sami BOUHLEL" <sami.bouhlel@predictix.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] test
Date: Wed, 01 Jul 2020 11:55:56 +0000
Message-ID: <91936.patch.71784a40fe91@nixpkgs.nixlore.dev>
In-Reply-To: <91936@nixpkgs.nixlore.dev>
References: <91936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91936/commits/71784a40fe91f06050f04c25f014d059602d7955
X-GitHub-Login: Bsami
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 README.md | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/README.md b/README.md
index 672fc7495ded..427658f6d865 100644
--- a/README.md
+++ b/README.md
@@ -18,8 +18,8 @@ custom changes on top of one of the channels, e.g. `nixos-14.12` for the latest
 release and `nixos-unstable` for the latest successful build of master:
 
 ```
-% git remote update channels
-% git rebase channels/nixos-14.12
+%  git remote update channels
+%  git rebase channels/nixos-14.12
 ```
 
 For pull-requests, please rebase onto nixpkgs `master`.
