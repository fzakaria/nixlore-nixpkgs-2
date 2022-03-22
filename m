From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.dunamai: init at 1.10.0
Date: Tue, 22 Mar 2022 11:49:29 +0000
Message-ID: <164784.r917094790@nixpkgs.nixlore.dev>
In-Reply-To: <164784@nixpkgs.nixlore.dev>
References: <164784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164784#pullrequestreview-917094790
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
- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/164784#issuecomment-1075077344)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-164784]$ ./results/python310Packages.dunamai/bin/dunamai 
usage: dunamai [-h] {from,check} ...
dunamai: error: the following arguments are required: command
```

Looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
