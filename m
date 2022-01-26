From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] volatility3: 1.0.1 -> 2.0.0
Date: Wed, 26 Jan 2022 22:35:56 +0000
Message-ID: <156002.r864187342@nixpkgs.nixlore.dev>
In-Reply-To: <156002@nixpkgs.nixlore.dev>
References: <156002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156002#pullrequestreview-864187342
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/156002#issuecomment-1022665755)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-156002-1]$ ./results/volatility3/bin/vol
Volatility 3 Framework 2.0.0
usage: volatility [-h] [-c CONFIG] [--parallelism 
[...]
```

Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
