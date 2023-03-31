From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] doc/stdenv/Dependencies: fix inference rule var name
Date: Fri, 31 Mar 2023 05:05:46 +0000
Message-ID: <224021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224021
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

t0 is mentioned in the conclusion so we cannot use placeholder in the premise.

Noticed in https://discourse.nixos.org/t/help-me-understand-propagation-rules/26848

---
GitHub: https://github.com/NixOS/nixpkgs/pull/224021
base-commit: 9f691a92db5219f1d2ab1aa4be0d1d36b13e84fa
