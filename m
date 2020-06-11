From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] linux: enable force feedback support in HID drivers
Date: Thu, 11 Jun 2020 10:45:07 +0000
Message-ID: <90135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90135
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Rumble, in my case (and @dustinlacewell's) for PlayStation controllers.

###### Things done

- [x] Tested force feedback with the modified kernel
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/90135
base-commit: 3a70659b4d012cd662be1579a662a4e00118c66c
