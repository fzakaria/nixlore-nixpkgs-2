From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] CODEOWNERS: add jonringer for all backport PRs
Date: Sat, 05 Feb 2022 19:01:00 +0000
Message-ID: <158267.patch.7a771785d60c@nixpkgs.nixlore.dev>
In-Reply-To: <158267@nixpkgs.nixlore.dev>
References: <158267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158267/commits/7a771785d60ceb7ede8adae7cb8d724d497fd7de
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/CODEOWNERS | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/.github/CODEOWNERS b/.github/CODEOWNERS
index 4b3109d449db..935097ed9d90 100644
--- a/.github/CODEOWNERS
+++ b/.github/CODEOWNERS
@@ -7,6 +7,9 @@
 # For documentation on this file, see https://help.github.com/articles/about-codeowners/
 # Mentioned users will get code review requests.
 
+# Release managers, release branch only
+/ @jonringer
+
 # This file
 /.github/CODEOWNERS @edolstra
 
