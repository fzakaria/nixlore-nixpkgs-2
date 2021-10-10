From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] suckit: init at 0.1.2
Date: Sun, 10 Oct 2021 09:02:08 +0000
Message-ID: <141147.r775646560@nixpkgs.nixlore.dev>
In-Reply-To: <141147@nixpkgs.nixlore.dev>
References: <141147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141147#pullrequestreview-775646560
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
- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/141147#issuecomment-939434550)
- [ ] all depending packages build
- [x] tested on x86_64
```bash
...ew/pr-141147]$ ./results/suckit/bin/suckit --help
suckit 0.1.2
CLI arguments

USAGE:
    suckit [FLAGS] [OPTIONS] <url>
[...]
```
Looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
