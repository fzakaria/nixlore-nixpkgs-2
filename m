From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] klee: init at 2.2
Date: Fri, 07 Jan 2022 08:05:18 +0000
Message-ID: <153014.r846364426@nixpkgs.nixlore.dev>
In-Reply-To: <153014@nixpkgs.nixlore.dev>
References: <153014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153014#pullrequestreview-846364426
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks.

Result of `nixpkgs-review pr 153014` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- klee

---
```shell
$ ./results/klee/bin/klee --version
KLEE 2.2 (https://klee.github.io)
  Build mode: Release (Asserts: ON)
  Build revision: unknown

LLVM (http://llvm.org/):
  LLVM version 9.0.1
  Optimized build.
  Default target: x86_64-unknown-linux-gnu
  Host CPU: znver1
```

Reviewed-by: c0bw3b <c0bw3b@users.noreply.github.com>
