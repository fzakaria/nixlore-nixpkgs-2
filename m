From: "Valentin Gagarin" <valentin.gagarin@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fix grammar
Date: Mon, 05 Jun 2023 16:32:14 +0000
Message-ID: <236111.patch.e5ea6e7a666d@nixpkgs.nixlore.dev>
In-Reply-To: <236111@nixpkgs.nixlore.dev>
References: <236111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236111/commits/e5ea6e7a666dd0a66c5a89ce7a93e156a255f014
X-GitHub-Login: bclement-ocp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/builders/fetchers.chapter.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/doc/builders/fetchers.chapter.md b/doc/builders/fetchers.chapter.md
index 7795c0f14080..4d4f3f427cd4 100644
--- a/doc/builders/fetchers.chapter.md
+++ b/doc/builders/fetchers.chapter.md
@@ -138,7 +138,7 @@ To use a different GitHub instance, use `githubBase` (defaults to `"github.com"`
 
 ## `fetchFromGitLab` {#fetchfromgitlab}
 
-This is used with GitLab repositories. It behaves similarly to `fetchFromGitHub`, expects `owner`, `repo`, `rev`, and `hash`.
+This is used with GitLab repositories. It behaves similarly to `fetchFromGitHub`, and expects `owner`, `repo`, `rev`, and `hash`.
 
 To use a specific GitLab instance, use `domain` (defaults to `"gitlab.com"`).
 
