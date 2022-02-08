From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] fluxcd: 0.26.1 -> 0.26.2
Date: Tue, 08 Feb 2022 17:34:47 +0000
Message-ID: <158660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158660
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fluxcd: 0.26.1 -> 0.26.2

This patch is important to fix (https://github.com/fluxcd/flux2/issues/2351):

`"✗ Kustomization/flux-system/flux-system dry-run failed, error: no matches for kind \"Kustomization\" in version \"kustomize.toolkit.fluxcd.io/v1beta2\"`

---
GitHub: https://github.com/NixOS/nixpkgs/pull/158660
base-commit: 767aa38fd5981ef97d611de37d63e1fcddd00a09
