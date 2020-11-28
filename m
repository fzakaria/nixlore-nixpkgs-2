From: "Lucas Eduardo" <lucas59356@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] Add anchor (suggestion)
Date: Sat, 28 Nov 2020 18:02:45 +0000
Message-ID: <105270.patch.62cefa195523@nixpkgs.nixlore.dev>
In-Reply-To: <105270@nixpkgs.nixlore.dev>
References: <105270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105270/commits/62cefa195523c551d9dbbd3ca664aa2d5c1159f9
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Ryan Mulligan <ryan@ryantm.com>
---
 doc/languages-frameworks/texlive.section.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/doc/languages-frameworks/texlive.section.md b/doc/languages-frameworks/texlive.section.md
index 715737ff06ec..562e193a66a4 100644
--- a/doc/languages-frameworks/texlive.section.md
+++ b/doc/languages-frameworks/texlive.section.md
@@ -1,5 +1,5 @@
 
-# TeX Live
+# TeX Live {#sec-language-texlive}
 
 Since release 15.09 there is a new TeX Live packaging that lives entirely under attribute `texlive`.
 
