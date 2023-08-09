From: "Silvan Mosberger" <contact@infinisil.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] CODEOWNERS: Add myself to PULL_REQUEST_TEMPLATE
Date: Wed, 09 Aug 2023 18:27:40 +0000
Message-ID: <248168.patch.69bbcbb06110@nixpkgs.nixlore.dev>
In-Reply-To: <248168@nixpkgs.nixlore.dev>
References: <248168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248168/commits/69bbcbb06110c9d95a2c5fc2bc636cc8a444ab7b
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Forgot about that in https://github.com/NixOS/nixpkgs/pull/248166
---
 .github/CODEOWNERS | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/.github/CODEOWNERS b/.github/CODEOWNERS
index a5723c25be03..45bc58a9def7 100644
--- a/.github/CODEOWNERS
+++ b/.github/CODEOWNERS
@@ -60,7 +60,7 @@
 
 # Contributor documentation
 /CONTRIBUTING.md @infinisil
-/.github/PULL_REQUEST_TEMPLATE.md
+/.github/PULL_REQUEST_TEMPLATE.md @infinisil
 /doc/contributing/ @fricklerhandwerk @infinisil
 /doc/contributing/contributing-to-documentation.chapter.md @jtojnar @fricklerhandwerk @infinisil
 
