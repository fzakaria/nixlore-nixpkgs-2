From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/5]_appstream:_0.14.4_=E2=86=92_0.15.2?=
Date: Sat, 26 Feb 2022 03:32:41 +0000
Message-ID: <161837.c1051547346@nixpkgs.nixlore.dev>
In-Reply-To: <161837@nixpkgs.nixlore.dev>
References: <161837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161837#issuecomment-1051547346
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/161837/checks?check_run_id=5342175316

libsForQt5.appstream-qt seems to build on x86_64-darwin now.

---

https://logs.nix.ci/?key=nixos/nixpkgs.161837&attempt_id=151c4a6b-45a9-433b-8680-cfdfc6ca6c27

What is this...? 
> error: a 'x86_64-darwin' with features {} is required to build '/nix/store/krvyc5dva94ipkw60qjh87v7325cc1ni-fix-paths.patch.drv', but I am a 'aarch64-darwin' with features {benchmark, big-parallel, nixos-test, recursive-nix}

Edit: succeed after retry... :rofl:
