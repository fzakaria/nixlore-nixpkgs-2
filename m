From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python37Packages.apache-airflow no longer builds on master
Date: Sun, 07 Jun 2020 15:43:43 +0000
Message-ID: <89746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89746
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Starting an issue to track, as this may involve several steps to fix.

First problem is that dependencies are broken from a pytest upgrade:
https://github.com/NixOS/nixpkgs/pull/89586

CC @ingenieroariel @jonringer @FRidh

---
GitHub: https://github.com/NixOS/nixpkgs/issues/89746
