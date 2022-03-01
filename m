From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?nixos-unstable_blocked_on_evaluation_error_=E2=80=9Cerror:_unex?= =?utf-8?q?pected_EOF_reading_a_line=E2=80=9D?=
Date: Tue, 01 Mar 2022 06:47:46 +0000
Message-ID: <162317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/162317
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixos-unstable` has been blocked for a week, and currently [fails to evaluate](https://hydra.nixos.org/jobset/nixos/trunk-combined#tabs-errors) with the dreaded `error: unexpected EOF reading a line`, which gives no information about where the real failure originated.

Previous/related issues:
- #83647
- #99236
- #108304
- #143937
- NixOS/hydra#728
- NixOS/hydra#822
- NixOS/hydra#1025
- #143216
- #144044
- #152427
- #160202

---
GitHub: https://github.com/NixOS/nixpkgs/issues/162317
