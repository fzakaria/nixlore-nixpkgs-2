From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asleap: init at 06-20-2021
Date: Wed, 15 Jun 2022 21:39:17 +0000
Message-ID: <175969.r1008188588@nixpkgs.nixlore.dev>
In-Reply-To: <175969@nixpkgs.nixlore.dev>
References: <175969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175969#pullrequestreview-1008188588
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
- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/175969#issuecomment-1156960225)
- [ ] all depending packages build
- [x] tested on x86_64
```bash
...ew/pr-175969]$ ./results/asleap/bin/asleap 
asleap 2.3 - actively recover LEAP/PPTP passwords. <jwright@hasborg.com>
asleap: Must supply an interface with -i, or a stored file with -r
Usage: asleap [options]
[...]
```
Looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
