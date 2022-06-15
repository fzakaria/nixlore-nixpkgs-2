From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chain-bench: init at 0.0.2
Date: Wed, 15 Jun 2022 20:49:43 +0000
Message-ID: <177777.r1008111356@nixpkgs.nixlore.dev>
In-Reply-To: <177777@nixpkgs.nixlore.dev>
References: <177777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177777#pullrequestreview-1008111356
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package path fits guidelines
- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] `meta.description` is set and fits guidelines
- [x] `meta.license` fits upstream license
- [x] `meta.maintainers` is set
- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/177777#issuecomment-1156915966)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-177777]$ ./results/chain-bench/bin/chain-bench 
Run CIS Benchmarks checks against your software supply chain

Usage:
  chain-bench [command]
[...]
```

Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
