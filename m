From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Python: Remove `python setup.py test` where used
Date: Sat, 22 May 2021 17:24:30 +0000
Message-ID: <124050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124050
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This setuptools commands has been officially deprecated. Currently it shows a deprecation warning, but will likely result in errors later.

Breaking up #115272 into individual issues.

cc @FRidh

---
GitHub: https://github.com/NixOS/nixpkgs/issues/124050
