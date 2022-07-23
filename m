From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] linuxKernel.packages.linux_5_18.mwprocapture: mark broken
Date: Sat, 23 Jul 2022 15:33:26 +0000
Message-ID: <182590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182590
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

linuxKernel.packages.linux_5_18.mwprocapture: mark broken

Tested as:
* `linuxKernel.packages.linux_5_15.mwprocapture` builds.
* `linuxKernel.packages.linux_5_18.mwprocapture` fails.

Notify maintainer: @MP2E

---
GitHub: https://github.com/NixOS/nixpkgs/pull/182590
base-commit: 0edbd991910ec1596bc7bdf25c1f9f0a2de68788
