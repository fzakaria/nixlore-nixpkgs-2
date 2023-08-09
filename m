From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] Improve the documentation of `lib.extends` and how it relates to overlays
Date: Wed, 09 Aug 2023 22:27:48 +0000
Message-ID: <248220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248220
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes
`lib.extends` is the part of Nixpkgs that actually implements how overlays work, but its documentation was rather poor. This is an attempt to improve it.

This also relates to @roberth's suggested improvements to the `lib.fix` documentation in https://github.com/NixOS/nixpkgs/pull/242318 and @amjoseph-nixpkgs's suggested improvements to the `extends` documentation in https://github.com/NixOS/nixpkgs/pull/245825.

## Things done
- [x] Built the documentation and checked that it looks alright.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/248220
base-commit: 537881264677bf0e0d85228fc1dba0f23d922e40
