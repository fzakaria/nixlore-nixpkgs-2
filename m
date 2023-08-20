From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/14] add license question
Date: Sun, 20 Aug 2023 13:33:39 +0000
Message-ID: <250352.patch.d7b1941ca8c5@nixpkgs.nixlore.dev>
In-Reply-To: <250352@nixpkgs.nixlore.dev>
References: <250352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250352/commits/d7b1941ca8c50ff500474bb864b634e921b41dd7
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/README.md | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/README.md b/pkgs/README.md
index 8f82bcc60dc1..ebfcc0d7bd06 100644
--- a/pkgs/README.md
+++ b/pkgs/README.md
@@ -26,6 +26,7 @@ See the [CONTRIBUTING.md](../CONTRIBUTING.md) document for more general informat
 Each new package has a cost for the maintainers, Hydra and users downloading
 Nixpkgs. Before adding a new package, please consider the following questions:
 * Is the package ready for general use? For example, if the author(s) is/are working towards the first release, it is probably too early.
+* Does the project have a license?
 * How realistic is it that it will be used by other people?
 * Are you going to maintain the package?
 
