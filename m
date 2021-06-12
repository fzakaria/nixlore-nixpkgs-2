From: "maralorn" <malte.brandy@maralorn.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/33] haskellPackages: HACKING.md, clarify PR title
Date: Sat, 12 Jun 2021 17:49:37 +0000
Message-ID: <126693.patch.74d7230259e7@nixpkgs.nixlore.dev>
In-Reply-To: <126693@nixpkgs.nixlore.dev>
References: <126693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126693/commits/74d7230259e7f3334a91bec4f7c3eab7de7983ad
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/HACKING.md | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/HACKING.md b/pkgs/development/haskell-modules/HACKING.md
index 21b1f7091fef..c230d29840cc 100644
--- a/pkgs/development/haskell-modules/HACKING.md
+++ b/pkgs/development/haskell-modules/HACKING.md
@@ -48,7 +48,9 @@ In this section we create the PR for merging `haskell-updates` into `master`.
 
 1.  Open a PR on Nixpkgs merging `haskell-updates` into `master`.
 
-Use the following message body:
+
+
+Use the title `haskellPackages: update stackage and hackage` and the following message body:
 
 ```markdown
 ### This Merge
