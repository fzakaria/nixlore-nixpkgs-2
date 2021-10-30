From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nsh: init at 0.4.2
Date: Sat, 30 Oct 2021 16:41:15 +0000
Message-ID: <143818.r793587562@nixpkgs.nixlore.dev>
In-Reply-To: <143818@nixpkgs.nixlore.dev>
References: <143818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143818#pullrequestreview-793587562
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
- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/143818#issuecomment-955436910)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-143818-1]$ ./results/nsh/bin/nsh 
~/.cache/nixpkgs-review/pr-143818-1 $ ls
build.nix  logs  nixpkgs  report.json  report.md  results  shell.nix
```

Looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
