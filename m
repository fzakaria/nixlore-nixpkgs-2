From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] linuxKernel.packages.linux_5_18.can-isotp: mark broken
Date: Sat, 23 Jul 2022 15:43:48 +0000
Message-ID: <182593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182593
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

linuxKernel.packages.linux_5_18.can-isotp: mark broken

Tested as:
* `linuxKernel.packages.linux_5_15.can-isotp` builds.
* `linuxKernel.packages.linux_5_18.can-isotp` fails. [Logs](https://termbin.com/to50)

Notify maintainer: @evck

---
GitHub: https://github.com/NixOS/nixpkgs/pull/182593
base-commit: 0edbd991910ec1596bc7bdf25c1f9f0a2de68788
