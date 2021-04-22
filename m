From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chezmoi: 2.0.9 -> 2.0.10
Date: Thu, 22 Apr 2021 08:26:45 +0000
Message-ID: <120164.r641916662@nixpkgs.nixlore.dev>
In-Reply-To: <120164@nixpkgs.nixlore.dev>
References: <120164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120164#pullrequestreview-641916662
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/120164#issuecomment-824644998)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-120164]$ ./results/chezmoi/bin/chezmoi unmanaged
.PortfolioPerformance
.ansible
.bash_history
.bundle
.cache
[...]
```

Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
