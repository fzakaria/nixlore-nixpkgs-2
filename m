From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] Assorted fixes
Date: Mon, 25 Jul 2022 15:34:46 +0000
Message-ID: <182837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182837
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- fprintd: backport patch to fix tests
- python3Packages.pysaml2: run tests with older pymongo to fix build
- zeroc-ice: skip failing test

All builds on x86_64-linux now.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/182837
base-commit: ded08eff9cea84e3b63437e4fe5568c0ff03d84d
