From: "Lorenzo Manacorda" <lorenzo@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] add more TODOs
Date: Tue, 25 Jul 2023 11:42:08 +0000
Message-ID: <245368.patch.9255f0ca7ae7@nixpkgs.nixlore.dev>
In-Reply-To: <245368@nixpkgs.nixlore.dev>
References: <245368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245368/commits/9255f0ca7ae7ac02e610a45447139d1647738386
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/stdenv/platform-support-tiers.chapter.md | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/doc/stdenv/platform-support-tiers.chapter.md b/doc/stdenv/platform-support-tiers.chapter.md
index cf44840ee7c1..a6f2161f6a75 100644
--- a/doc/stdenv/platform-support-tiers.chapter.md
+++ b/doc/stdenv/platform-support-tiers.chapter.md
@@ -5,7 +5,8 @@ In the context of Nixpkgs, a *platform* can mean a CPU architecture, a
 
 Nixpkgs defines 7 platform *support tiers*, meaning levels of support for each platform.
 
-**TODO**: change build successfully to a definition of "work".
+- **TODO**: change "build successfully" to a definition of "work" that includes tests?
+- **TODO**: mention binary cache?
 
 ## Tier 1 {#platform-support-tier-1}
 
