From: "Evils" <evils.devils@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] PR template: link to Submitting changes for breakage footer
Date: Mon, 27 Dec 2021 17:45:49 +0000
Message-ID: <152358.patch.96154e47742c@nixpkgs.nixlore.dev>
In-Reply-To: <152358@nixpkgs.nixlore.dev>
References: <152358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152358/commits/96154e47742cdce77b499f5000f22abcd00ced4a
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/PULL_REQUEST_TEMPLATE.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/.github/PULL_REQUEST_TEMPLATE.md b/.github/PULL_REQUEST_TEMPLATE.md
index 320f9903541b..a148a644d914 100644
--- a/.github/PULL_REQUEST_TEMPLATE.md
+++ b/.github/PULL_REQUEST_TEMPLATE.md
@@ -33,5 +33,5 @@ Reviewing guidelines: https://nixos.org/manual/nixpkgs/unstable/#chap-reviewing-
   - [ ] (Module updates) Added a release notes entry if the change is significant
   - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
   - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
-  - [ ] (Breaking change) Added a `breaks things:` footer to each commit that breaks compatibility (see [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#submitting-changes))
+  - [ ] (Breaking change) Added a `breaks things:` footer to each commit that breaks compatibility (see [Submitting changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#submitting-changes))
 - [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).
