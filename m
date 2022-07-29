From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2022-07-29
Date: Fri, 29 Jul 2022 18:51:18 +0000
Message-ID: <183748.c1199852238@nixpkgs.nixlore.dev>
In-Reply-To: <183748@nixpkgs.nixlore.dev>
References: <183748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183748#issuecomment-1199852238
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Highlight reel:
| commit      | description |
| ------------| ----------- |
| 0e16aa7b56a | bintools-wrapper: symlink ar too |
| ce7e118975b | libbpf: 0.8.0 -> 0.8.1 |
| b21e1b5d1ab | opencv: Use OpenJPEG from nixpkgs instead of vendored copy |
| 05a57534dfa | openal: 1.22.0 -> 1.22.2 |
| 020ca659d7f | alsa-lib: 1.2.7.1 -> 1.2.7.2 |
| 5f72e1707af | nettle: 3.7.3 -> 3.8 |
| eece5d0dc0b | gcc: enable stripping for cross-compilers |
| 30a8dc71985 | libva: 2.14.0 -> 2.15.0 |
| 16e8c11629f | harfbuzz: 3.3.2 → 5.0.1 |
| 649646d7b7c | openssl: split runtime dependencies of static builds into a separate output (#182444) |
| 272fc53af16 | glibc: 2.34-210 -> 2.35-163 (glibc-2.35) |
| f348f9e3081 | sqlite: 3.39.1 -> 3.39.2 |
| e7de3e88fb3 | gitMinimal: set perlSupport=false |
| c9183d37385 | nixos/systemd: make sure all the device nodes are created in stage1 |
| b30534eb027 | openldap: load client config from /etc, not the nix store |
| e682dd84cff | bintools-wrapper: symlink unsymlinked binaries from -unwrapped |
| 1487fabf609 | glibc: enable Intel CET on x86 |
| 8f3c8aee8ad | glibc: explicitly enable stack-protector |
| 34b92568d1d | glibc: remove obsolete configure option |
| 940b020fe73 | qtbase: Fix build for aarch64-darwin |
| e11279e9629 | openldap: 2.6.2 -> 2.6.3 |
| b060076e212 | cc-wrapper: broaden explicit libc++abi linking for LLVM stdenv |
| 2cc754a7baa | cc-wrapper: Fortran: disable stackprotector hardening on darwin aarch64 |
