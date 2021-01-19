From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bingrep: 0.8.2 -> 0.8.4
Date: Tue, 19 Jan 2021 07:57:07 +0000
Message-ID: <109909.r570980201@nixpkgs.nixlore.dev>
In-Reply-To: <109909@nixpkgs.nixlore.dev>
References: <109909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109909#pullrequestreview-570980201
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package build (see https://github.com/NixOS/nixpkgs/pull/109909#issuecomment-762668004)
- [ ] all depending packages build
- [x] executables tested on x86_64
```bash
...ew/pr-109909]$ ./results/bingrep/bin/bingrep -h
bingrep 0.8.4
bingrep - grepping through binaries since 2017

USAGE:
    bingrep [FLAGS] [OPTIONS] <input>

[...]
```
Looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
