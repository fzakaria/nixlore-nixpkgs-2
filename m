From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mdcat: 0.26.1 -> 0.27.1, remove inactive maintainer
Date: Wed, 01 Jun 2022 19:25:36 +0000
Message-ID: <175789.r992570106@nixpkgs.nixlore.dev>
In-Reply-To: <175789@nixpkgs.nixlore.dev>
References: <175789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175789#pullrequestreview-992570106
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/175789#issuecomment-1144044345)
- [ ] all depending packages build
- [x] tested on x86_64
```bash
...pkgs-review/pr-175789]$ ./results/mdcat/bin/mdcat -h
mdcat 0.27.1
Sebastian Wiesner <sebastian@swsnr.de>
cat for markdown: Show markdown documents in terminals
[...]
```
Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
