From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] [20.03] Add cuda 11
Date: Wed, 26 Aug 2020 19:30:02 +0000
Message-ID: <96398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96398
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This includes part of https://github.com/NixOS/nixpkgs/pull/95727 for 20.03. Leaving out the nccl update because that would drop support for cuda 9. So this just adds the base cudatoolkit11 library.

/cc @bhipple

---
GitHub: https://github.com/NixOS/nixpkgs/pull/96398
base-commit: feff2fa6659799fe7439038b3eba453d62a16e69
