From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_treewide:_lib.concatStrings_(lib.intersperse_..?= =?utf-8?q?.)_->_lib.concatStringsSep_=E2=80=A6?=
Date: Sat, 28 Aug 2021 17:43:23 +0000
Message-ID: <136043.c907661906@nixpkgs.nixlore.dev>
In-Reply-To: <136043@nixpkgs.nixlore.dev>
References: <136043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136043#issuecomment-907661906
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like the builtin has been available for 6 years: https://github.com/NixOS/nix/commit/2e8fd4c5cdeb59ae2bd403aa5069993303e8388e https://github.com/NixOS/nixpkgs/commit/6f6f66ac98218ed3061c75375784d12c5fceb687
and the lib function was added in 2007: https://github.com/NixOS/nixpkgs/commit/c5e1ae5eaf0cc67f3ea626bd4160150fa6ba6d7b#diff-4aecbadc9933d0cd7e981c6f8589433c9b828e9d0db237151592010b5a5dbc4eR41
