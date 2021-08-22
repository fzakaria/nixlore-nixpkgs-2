From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs-autobackup: init at 3.1
Date: Sun, 22 Aug 2021 19:32:44 +0000
Message-ID: <135206.c903319220@nixpkgs.nixlore.dev>
In-Reply-To: <135206@nixpkgs.nixlore.dev>
References: <135206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135206#issuecomment-903319220
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 135206` at a1d59e95 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- zfs-autobackup

  1 suggestion:

- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/tools/backup/zfs-autobackup/default.nix:25:0:
```
   |
25 |     description = "ZFS backup, replicationand snapshot tool";
   | ^
```
--------

Result of `nixpkgs-review pr 135206` at a1d59e95 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- zfs-autobackup

  1 suggestion:

- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/tools/backup/zfs-autobackup/default.nix:25:0:
```
   |
25 |     description = "ZFS backup, replicationand snapshot tool";
   | ^
```
