From: "Farseen" <github@itsfarseen.anonaddy.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Update doc/languages-frameworks/rust.section.md
Date: Wed, 06 Jul 2022 07:28:36 +0000
Message-ID: <180322.patch.7c9b90a36357@nixpkgs.nixlore.dev>
In-Reply-To: <180322@nixpkgs.nixlore.dev>
References: <180322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180322/commits/7c9b90a363577718061d5e14da082d6118a3a20e
X-GitHub-Login: itsfarseen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Janik <80165193+Janik-Haag@users.noreply.github.com>
---
 doc/languages-frameworks/rust.section.md | 1 -
 1 file changed, 1 deletion(-)

diff --git a/doc/languages-frameworks/rust.section.md b/doc/languages-frameworks/rust.section.md
index ecadea8f8999..5168e8585002 100644
--- a/doc/languages-frameworks/rust.section.md
+++ b/doc/languages-frameworks/rust.section.md
@@ -242,7 +242,6 @@ rustPlatform.buildRustPackage rec {
 }
 ```
 
-
 ### Cross compilation {#cross-compilation}
 
 By default, Rust packages are compiled for the host platform, just like any
