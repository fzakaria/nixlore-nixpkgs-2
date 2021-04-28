From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bpytop: 1.0.63 -> 1.0.64
Date: Wed, 28 Apr 2021 07:05:17 +0000
Message-ID: <120974.r646662690@nixpkgs.nixlore.dev>
In-Reply-To: <120974@nixpkgs.nixlore.dev>
References: <120974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120974#pullrequestreview-646662690
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/120974#issuecomment-828192053)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-120974]$ ./results/bpytop/bin/bpytop -h
usage: bpytop.py [-h] [-b BOXES] [-lc] [-v] [--debug]

optional arguments:
  -h, --help            show this help message and exit                  
```

Change looks good to me. TUI works.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
