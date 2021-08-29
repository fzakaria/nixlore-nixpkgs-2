From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] genact: init at 0.11.0
Date: Sun, 29 Aug 2021 21:02:31 +0000
Message-ID: <135735.r741151500@nixpkgs.nixlore.dev>
In-Reply-To: <135735@nixpkgs.nixlore.dev>
References: <135735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135735#pullrequestreview-741151500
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
- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/135735#issuecomment-907871757)
- [ ] all depending packages build
- [x] tested on x86_64
```bash
...ew/pr-135735]$ ./results/genact/bin/genact -h
genact 0.11.0
Sven-Hendrik Haase <svenstaro@gmail.com>
A nonsense activity generator
[...]
```
Looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
