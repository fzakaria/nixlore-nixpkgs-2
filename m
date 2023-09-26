From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] `lib.fileset.intersection`: init
Date: Tue, 26 Sep 2023 00:21:37 +0000
Message-ID: <257356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257356
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

This is another split off from the [WIP fileset combinators PR](https://github.com/NixOS/nixpkgs/pull/222981).
This adds one function:
- `lib.fileset.intersection`: Computes the intersection between two file sets

This work is sponsored by [Antithesis](https://antithesis.com/) :sparkles:

## Things done
- [x] Tests
- [x] Documentation

---
GitHub: https://github.com/NixOS/nixpkgs/pull/257356
base-commit: e9057e8338af0c08b0fcf546e45d529987fa1109
