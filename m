From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] CODEOWNERS: add romildo to OCaml
Date: Wed, 15 Mar 2023 11:33:24 +0000
Message-ID: <221307.patch.92773fb8893f@nixpkgs.nixlore.dev>
In-Reply-To: <221307@nixpkgs.nixlore.dev>
References: <221307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221307/commits/92773fb8893fb9ab9d95ac37879d16c3bb440291
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/CODEOWNERS | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/.github/CODEOWNERS b/.github/CODEOWNERS
index eb20b95a9d2d..3cb09faf4390 100644
--- a/.github/CODEOWNERS
+++ b/.github/CODEOWNERS
@@ -312,6 +312,6 @@ pkgs/development/python-modules/buildcatrust/ @ajs124 @lukegb @mweinelt
 /doc/languages-frameworks/javascript.section.md @winterqt
 
 # OCaml
-/pkgs/build-support/ocaml           @ulrikstrid @superherointj
-/pkgs/development/compilers/ocaml   @ulrikstrid @superherointj
-/pkgs/development/ocaml-modules     @ulrikstrid @superherointj
+/pkgs/build-support/ocaml           @romildo @superherointj @ulrikstrid
+/pkgs/development/compilers/ocaml   @romildo @superherointj @ulrikstrid
+/pkgs/development/ocaml-modules     @romildo @superherointj @ulrikstrid
