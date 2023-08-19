From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmospwd: init at 5.1
Date: Sat, 19 Aug 2023 18:42:48 +0000
Message-ID: <249457.r1585717025@nixpkgs.nixlore.dev>
In-Reply-To: <249457@nixpkgs.nixlore.dev>
References: <249457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249457#pullrequestreview-1585717025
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
- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/249457#issuecomment-1685081708)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-249457-1]$ sudo ./results/cmospwd/bin/cmospwd 
CmosPwd - BIOS Cracker 5.1, Februar 2008, Copyright 1996-2008
GRENIER Christophe, grenier@cgsecurity.org
http://www.cgsecurity.org/

Keyboard : US
Acer/IBM                     [S  D   ][       ]
AMI BIOS                     [#  Yoo]
AMI WinBIOS (12/15/93)       [9     ]
AMI WinBIOS 2.5              [      ][][][]
[...]
```

Looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
