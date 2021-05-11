From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/12] [20.09] Kernels 2021-05-09
Date: Tue, 11 May 2021 20:26:07 +0000
Message-ID: <122630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122630
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Backport #121901 

Things that didn't get backported
- linux-rt5_10
- linux-rt5_4
- latest-libre (marked as broken on master, but not on release-20.09)

###### Things done

- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
(cherry picked from commit f1b9f8023d11155bf72f56aafaa6009f51284942)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/122630
base-commit: 99ba06d51b46af1928bfa352b4e7803069989558
