From: "David Arnold" <dar@xoe.solutions>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/17] wording
Date: Tue, 07 Jul 2020 17:59:30 +0000
Message-ID: <92612.patch.1c5a7b3d9727@nixpkgs.nixlore.dev>
In-Reply-To: <92612@nixpkgs.nixlore.dev>
References: <92612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92612/commits/1c5a7b3d97277a58df1eb81e2a204827efb8aee8
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/PULL_REQUEST_TEMPLATE.md | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/.github/PULL_REQUEST_TEMPLATE.md b/.github/PULL_REQUEST_TEMPLATE.md
index ea3116394b6a..719f4312c0c5 100644
--- a/.github/PULL_REQUEST_TEMPLATE.md
+++ b/.github/PULL_REQUEST_TEMPLATE.md
@@ -32,7 +32,8 @@ Requirements:
    - [ ] Manually tested execution of all binary files (usually in `./result/bin/`)
    - [ ] If ok, posted the results: `nix-shell> nixpkgs-review post-result`
 
-- Tick the the platform(s) at hand that you did built on (more is better, reviewers are encouraged to complement):
+- Platform(s), I built on (reviewers, please complement!):
+<!-- more is better, reviewers might complement -->
    - [ ] NixOS
    - [ ] macOS
    - [ ] other Linux (Ubuntu, Archlinux, Alpine, etc.). Please specify: ...
@@ -42,7 +43,7 @@ Requirements:
 
 - [ ] No documentation affected by this change
 
-- [ ] Or: Ensured that relevant documentation is up to date
+- [ ] Or: ensured that relevant documentation is up to date
 
 - [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
 
