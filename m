From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] parsero: init at 0.81
Date: Wed, 03 Aug 2022 19:24:25 +0000
Message-ID: <184952.r1060883381@nixpkgs.nixlore.dev>
In-Reply-To: <184952@nixpkgs.nixlore.dev>
References: <184952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184952#pullrequestreview-1060883381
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
- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/184952#issuecomment-1204377177)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-184952]$ ./results/parsero/bin/parsero 

      ____                               
     |  _ \ __ _ _ __ ___  ___ _ __ ___  
     | |_) / _` | '__/ __|/ _ \ '__/ _ \ 
     |  __/ (_| | |  \__ \  __/ | | (_) |
     |_|   \__,_|_|  |___/\___|_|  \___/ 

usage: parsero [-h] [-u URL] [-o] [-sb] [-f FILE]

options:
[...]
```
Looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
