From: "David Arnold" <dar@xoe.solutions>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/17] obsolete comments instruction
Date: Tue, 07 Jul 2020 17:59:34 +0000
Message-ID: <92612.patch.040cdcfc6e98@nixpkgs.nixlore.dev>
In-Reply-To: <92612@nixpkgs.nixlore.dev>
References: <92612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92612/commits/040cdcfc6e985a4f70f0cea8a0fa08ae81d89269
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`editor ./report.md` fits the bill
---
 .github/PULL_REQUEST_TEMPLATE.md | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/.github/PULL_REQUEST_TEMPLATE.md b/.github/PULL_REQUEST_TEMPLATE.md
index fd8fad5b3e71..5cb97307fb85 100644
--- a/.github/PULL_REQUEST_TEMPLATE.md
+++ b/.github/PULL_REQUEST_TEMPLATE.md
@@ -5,9 +5,6 @@ reviews of other pull requests, especially simple package updates.
 You can start by reviewing packages on your platform to complement the
 author's platform (see steps below).
 
-In any case, just leave a comment describing what you have tested in the
-relevant package/service.
-
 List of open PRs: https://github.com/NixOS/nixpkgs/pulls
 Marvin needs_reviewer: https://github.com/NixOS/nixpkgs/pulls?q=is%3Apr+is%3Aopen+label%3Aneeds_reviewer+
 Marvin needs_merger: https://github.com/NixOS/nixpkgs/pulls?q=is%3Apr+is%3Aopen+label%3Aneeds_merger+
