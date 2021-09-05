From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pax-utils: 1.2.8 -> 1.3.3
Date: Sun, 05 Sep 2021 09:18:21 +0000
Message-ID: <136055.r746630542@nixpkgs.nixlore.dev>
In-Reply-To: <136055@nixpkgs.nixlore.dev>
References: <136055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136055#pullrequestreview-746630542
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/136055#issuecomment-913115477)
- [ ] all depending packages build
- [x] tested on x86_64
```bash
...ew/pr-136055-1]$ ./results/pax-utils/bin/symtree 
Display libraries that satisfy undefined symbols, as a tree

Usage: symtree [options] <ELF file[s]>
[...]
```
Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
