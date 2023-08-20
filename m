From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/14] add duration recommendation
Date: Sun, 20 Aug 2023 13:33:41 +0000
Message-ID: <250352.patch.a0378d09042d@nixpkgs.nixlore.dev>
In-Reply-To: <250352@nixpkgs.nixlore.dev>
References: <250352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250352/commits/a0378d09042d3cc4ed5166d20c7f0f9f27913511
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/README.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/README.md b/pkgs/README.md
index 9ed2c1d83f2c..f9150a464ae0 100644
--- a/pkgs/README.md
+++ b/pkgs/README.md
@@ -28,7 +28,7 @@ Nixpkgs. Before adding a new package, please consider the following questions:
 * Is the package ready for general use? For example, if the author(s) is/are working towards the first release, it is probably too early.
 * Does the project have a license?
 * How realistic is it that it will be used by other people?
-* Are you going to maintain the package?
+* Are you going to maintain the package? A good time-frame would be for at least the next release or longer.
 
 If any of these questions' answer is no, then you should probably not add the
 package. This is a general framework of understanding and exceptions might
