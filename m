From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ledger: 3.1.3 -> 3.2.*
Date: Sun, 28 Jun 2020 03:38:45 +0000
Message-ID: <91702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91702
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like [upstream ledger has had a new release](https://github.com/ledger/ledger/releases), which among other things ports to python3.  It'd be great to update the package version in NixPkgs.

I gave it a shot myself, but it looks like there are some CMake changes the expression will need to adapt to; maybe someone closer has better context.

CC maintainer @jwiegley

---
GitHub: https://github.com/NixOS/nixpkgs/issues/91702
