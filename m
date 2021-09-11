From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gofu: init at unstable-2021-09-11
Date: Sat, 11 Sep 2021 17:26:29 +0000
Message-ID: <137407.r751934327@nixpkgs.nixlore.dev>
In-Reply-To: <137407@nixpkgs.nixlore.dev>
References: <137407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137407#pullrequestreview-751934327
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
- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/137407#issuecomment-917441573)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-137407]$ ./results/gofu/bin/gofu prettyprompt
fabaff@nixos .cache/nixpkgs-review/pr-137407 -------------------------------------------------------------
$ 
[nix-shell:~/.cache/nixpkgs-review/pr-137407]$ 
[...]
```

Looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
