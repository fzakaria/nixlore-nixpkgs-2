From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chezmoi: 2.0.5 -> 2.0.7
Date: Thu, 01 Apr 2021 07:04:34 +0000
Message-ID: <118200.r625955771@nixpkgs.nixlore.dev>
In-Reply-To: <118200@nixpkgs.nixlore.dev>
References: <118200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118200#pullrequestreview-625955771
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/118200#issuecomment-811694452)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-118200]$ ./results/chezmoi/bin/chezmoi unmanaged
.PortfolioPerformance
.ansible
.bash_history
.bundle
.cache
[...]
```

Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
