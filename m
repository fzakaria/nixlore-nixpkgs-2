From: "Lorenzo Manacorda" <lorenzo@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] doc: s/should/must when rule is mandatory
Date: Fri, 30 Apr 2021 18:39:29 +0000
Message-ID: <121306.patch.b02ff594eb04@nixpkgs.nixlore.dev>
In-Reply-To: <121306@nixpkgs.nixlore.dev>
References: <121306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121306/commits/b02ff594eb0477b27e73cb613936e7b517ad0545
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/contributing/coding-conventions.chapter.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/doc/contributing/coding-conventions.chapter.md b/doc/contributing/coding-conventions.chapter.md
index 47cdb843c76b..aabec355a025 100644
--- a/doc/contributing/coding-conventions.chapter.md
+++ b/doc/contributing/coding-conventions.chapter.md
@@ -78,7 +78,7 @@ not
 
   if it's a short call.
 
-- In attribute sets or lists that span multiple lines, the attribute names or list elements should be indented and aligned:
+- In attribute sets or lists that span multiple lines, the attribute names or list elements must be indented and aligned:
 
   ```nix
   # A long list.
