From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/20]_x86=5F64-darwin:_fix_packages_that_won?= =?utf-8?q?=E2=80=99t_build?=
Date: Wed, 13 Jul 2022 05:16:47 +0000
Message-ID: <180931.c1182776154@nixpkgs.nixlore.dev>
In-Reply-To: <180931@nixpkgs.nixlore.dev>
References: <180931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180931#issuecomment-1182776154
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 180931` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- llvmPackages_10.clangNoLibc
- llvmPackages_7.clangNoLibc
- llvmPackages_8.clangNoLibc
- llvmPackages_9.clangNoLibc

  1 package failed to build:

- vc4-newlib

  34 packages built:

- aspino
- bintoolsNoLibc
- binutilsNoLibc
- bsnes-hd
- btop
- bullet-roboschool
- crossLibcStdenv
- llvmPackages.bintoolsNoLibc
- llvmPackages.clangNoCompilerRt
- llvmPackages.clangNoLibc
- llvmPackages.compiler-rt-no-libc
- llvmPackages_10.bintoolsNoLibc
- llvmPackages_10.clangNoCompilerRt
- llvmPackages_12.bintoolsNoLibc
- llvmPackages_12.clangNoCompilerRt
- llvmPackages_12.clangNoLibc
- llvmPackages_13.bintoolsNoLibc
- llvmPackages_13.clangNoCompilerRt
- llvmPackages_13.clangNoLibc
- llvmPackages_14.bintoolsNoLibc
- llvmPackages_14.clangNoCompilerRt
- llvmPackages_14.clangNoLibc
- llvmPackages_7.bintoolsNoLibc
- llvmPackages_7.clangNoCompilerRt
- llvmPackages_8.bintoolsNoLibc
- llvmPackages_8.clangNoCompilerRt
- llvmPackages_9.bintoolsNoLibc
- llvmPackages_9.clangNoCompilerRt
- newlib-nanoCross
- newlibCross
- or1k-newlib
- preLibcCrossHeaders
- rustpython
- vengi-tools
