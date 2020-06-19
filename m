From: "pwetzel" <pwetzel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mwprocapture: 1.2.4054 -> 1.2.4177
Date: Fri, 19 Jun 2020 00:35:47 +0000
Message-ID: <91074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91074
X-GitHub-Login: pwetzel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Version bump provides compatibility with Linux kernels in the 5.x series.

20.03 should have this also (see #91075), package is broken right now.

###### Things done
Tested driver and utilities with Pro Capture HDMI hardware.

- Built on platform(s)
   - [X] NixOS
- [X] Tested execution of all binary files (usually in `./result/bin/`)

- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/91074
base-commit: a84cbb60f0296210be03c08d243670dd18a3f6eb
