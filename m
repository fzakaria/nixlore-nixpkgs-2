From: "Silvan Mosberger" <silvan.mosberger@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/42] CONTRIBUTING.md: Coding conventions -> code conventions
Date: Mon, 24 Jul 2023 21:20:11 +0000
Message-ID: <245243.patch.99c6942d83b7@nixpkgs.nixlore.dev>
In-Reply-To: <245243@nixpkgs.nixlore.dev>
References: <245243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245243/commits/99c6942d83b73fbb741f4806da83b2fb03e9daee
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's not conventions about how to do coding, it's about what the code
should look like
---
 CONTRIBUTING.md | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
index b5d5a158b4b6..314e174cf5d2 100644
--- a/CONTRIBUTING.md
+++ b/CONTRIBUTING.md
@@ -373,7 +373,8 @@ However, many changes are able to be backported, including:
 - Services which require a client to be up-to-date regardless. (E.g. `spotify`, `steam`, or `discord`)
 - Security critical applications (E.g. `firefox`)
 
-## Coding conventions {#chap-conventions}
+
+## Code conventions
 
 ### File naming and organisation {#sec-organisation}
 
