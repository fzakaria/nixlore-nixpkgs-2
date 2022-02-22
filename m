From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ddosify: 0.7.3 -> 0.7.4
Date: Tue, 22 Feb 2022 09:02:41 +0000
Message-ID: <161315.r889477605@nixpkgs.nixlore.dev>
In-Reply-To: <161315@nixpkgs.nixlore.dev>
References: <161315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161315#pullrequestreview-889477605
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/161315#issuecomment-1047567972)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-161315]$ ./results/ddosify/bin/ddosify -h
flag needs an argument: -h
Usage of ./results/ddosify/bin/ddosify:
[...]
```

Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
