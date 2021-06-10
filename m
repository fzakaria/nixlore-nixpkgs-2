From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] build-support.ocaml.dune: check for minimalOCamlVersion typo
Date: Thu, 10 Jun 2021 14:21:13 +0000
Message-ID: <126488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126488
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

build-support.ocaml.dune:
* accept both `minimalOcamlVersion` and `minimumOCamlVersion` silently.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/126488
base-commit: 6a1ca229f5d811fc3fce512206d1eeb2ba7182c4
