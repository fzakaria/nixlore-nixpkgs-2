From: "Graham Fawcett" <graham.fawcett@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Update doc/languages-frameworks/ocaml.section.md
Date: Sun, 20 Jun 2021 00:16:43 +0000
Message-ID: <127520.patch.e2c7a4110296@nixpkgs.nixlore.dev>
In-Reply-To: <127520@nixpkgs.nixlore.dev>
References: <127520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127520/commits/e2c7a4110296cb6dc671ca7ceba65a20cd2f825c
X-GitHub-Login: gmfawcett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Vincent Laporte <vbgl@users.noreply.github.com>
---
 doc/languages-frameworks/ocaml.section.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/doc/languages-frameworks/ocaml.section.md b/doc/languages-frameworks/ocaml.section.md
index cf33dd4b50a6..10f3aaa4b7e6 100644
--- a/doc/languages-frameworks/ocaml.section.md
+++ b/doc/languages-frameworks/ocaml.section.md
@@ -6,7 +6,7 @@ Given that most of the OCaml ecosystem is now built with dune, nixpkgs includes
 
 Here is a simple package example.
 
-- It defines an (optional) attribute `minimumOCamlVersion` that will be used to
+- It defines an (optional) attribute `minimalOCamlVersion` that will be used to
   throw a descriptive evaluation error if building with an older OCaml is
   attempted.
 
