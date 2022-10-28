From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/vdirsyncer: fix description
Date: Fri, 28 Oct 2022 10:03:58 +0000
Message-ID: <198247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198247
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The nixos-search import is currently [failing](https://github.com/NixOS/nixos-search/actions/runs/3344181785/jobs/5538245834) because of this, please merge ASAP.

ping @schnusch @SuperSandro2000

(One might also wonder if there's any sense in having two markers with the same semantics ("this is a MarkDown string") and whether we should merge them... cc @pennae)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/198247
base-commit: 8b50c1b90548e9b2979859ee2deab63e3681b2aa
