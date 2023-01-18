From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Tracking issue: treewide rewrite of `data/fonts` to use stdenvNoCC
Date: Wed, 18 Jan 2023 17:54:07 +0000
Message-ID: <211429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211429
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Given the quick and not so clean change done in #211158 caused by the change on semantics of `fetchzip` (#173430), it is imperative to use a cleaner approach.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/211429
