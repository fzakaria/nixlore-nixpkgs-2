From: "Ulrik Strid" <ulrik.strid@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] CODEOWNERS: add OCaml team
Date: Wed, 15 Mar 2023 11:33:23 +0000
Message-ID: <221307.patch.b157975e0f29@nixpkgs.nixlore.dev>
In-Reply-To: <221307@nixpkgs.nixlore.dev>
References: <221307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221307/commits/b157975e0f294ec49b27988e55cd125e77fd5dfe
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: superherointj <5861043+superherointj@users.noreply.github.com>
---
 .github/CODEOWNERS | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/.github/CODEOWNERS b/.github/CODEOWNERS
index b202fcd13ec1..eb20b95a9d2d 100644
--- a/.github/CODEOWNERS
+++ b/.github/CODEOWNERS
@@ -310,3 +310,8 @@ pkgs/development/python-modules/buildcatrust/ @ajs124 @lukegb @mweinelt
 /pkgs/build-support/node/build-npm-package      @winterqt
 /pkgs/build-support/node/fetch-npm-deps         @winterqt
 /doc/languages-frameworks/javascript.section.md @winterqt
+
+# OCaml
+/pkgs/build-support/ocaml           @ulrikstrid @superherointj
+/pkgs/development/compilers/ocaml   @ulrikstrid @superherointj
+/pkgs/development/ocaml-modules     @ulrikstrid @superherointj
