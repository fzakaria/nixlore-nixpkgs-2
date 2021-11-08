From: "Guillaume Girol" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update doc/languages-frameworks/ocaml.section.md
Date: Mon, 08 Nov 2021 19:22:15 +0000
Message-ID: <145100.patch.45a79f2d937d@nixpkgs.nixlore.dev>
In-Reply-To: <145100@nixpkgs.nixlore.dev>
References: <145100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145100/commits/45a79f2d937d2fdd817be059a02e8916d8db4bff
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Dmitry Kalinkin <dmitry.kalinkin@gmail.com>
---
 doc/languages-frameworks/ocaml.section.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/doc/languages-frameworks/ocaml.section.md b/doc/languages-frameworks/ocaml.section.md
index f937e26ad937..d266a032268c 100644
--- a/doc/languages-frameworks/ocaml.section.md
+++ b/doc/languages-frameworks/ocaml.section.md
@@ -1,6 +1,6 @@
 # OCaml {#sec-language-ocaml}
 
-## End-user guide {#sec-language-ocaml-end-user}
+## User guide {#sec-language-ocaml-user-guide}
 
 OCaml libraries are available in attribute sets of the form `ocaml-ng.ocamlPackages_X_XX` where X is to be replaced with the desired compiler version. For example, ocamlgraph compiled with OCaml 4.12 can be found in `ocaml-ng.ocamlPackages_4_12.ocamlgraph`. The compiler itself is also located in this set, under the name `ocaml`.
 
