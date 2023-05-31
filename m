From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/33] lib/tests/triples.nix: reword comment
Date: Wed, 31 May 2023 16:54:17 +0000
Message-ID: <235230.patch.95d0b0ed6998@nixpkgs.nixlore.dev>
In-Reply-To: <235230@nixpkgs.nixlore.dev>
References: <235230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235230/commits/95d0b0ed69987e6712e61ba2d6c14215f64ecd4e
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/tests/triples.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/tests/triples.nix b/lib/tests/triples.nix
index fa87a58581ab..5e0456301644 100644
--- a/lib/tests/triples.nix
+++ b/lib/tests/triples.nix
@@ -19,7 +19,7 @@
 #
 # 1. has an executable (i.e. unambiguous) specification
 # 2. covers a superset of the systems on which nixpkgs could be useful
-# 3. is *not* under nixpkgs' control (bickering/drama avoidance)
+# 3. is *not* under nixpkgs' control, to minimize bikeshedding/debate
 # 4. emanates from an organization (GNU) which understands that
 #    the taxonomy is not merely an implementation detail of one of
 #    their software products, and has demonstrated this
