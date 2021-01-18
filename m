From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gospider: 1.1.4 -> 1.1.5
Date: Mon, 18 Jan 2021 23:23:18 +0000
Message-ID: <109846.r570820055@nixpkgs.nixlore.dev>
In-Reply-To: <109846@nixpkgs.nixlore.dev>
References: <109846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109846#pullrequestreview-570820055
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package build (see https://github.com/NixOS/nixpkgs/pull/109846#issuecomment-762510894)
- [ ] all depending packages build
- [x] executables tested on x86_64

```bash
ew/pr-109846]$ ./results/gospider/bin/gospider -h
Fast web spider written in Go - v1.1.4 by @thebl4ckturtle & @j3ssiejjj

Usage:
  gospider [flags]
[...]
```

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
