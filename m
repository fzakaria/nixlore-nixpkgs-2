From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] toast: init at 0.45.5
Date: Sun, 30 Oct 2022 08:47:45 +0000
Message-ID: <198427.r1161081244@nixpkgs.nixlore.dev>
In-Reply-To: <198427@nixpkgs.nixlore.dev>
References: <198427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198427#pullrequestreview-1161081244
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
- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/198427#issuecomment-1296171312)
- [ ] all depending packages build
- [x] tested on x86_64
```bash
...ew/pr-198427]$ ./results/toast/bin/toast -h
Toast 0.45.5
Stephan Boyer <stephan@stephanboyer.com>
Toast is a containerized build system.

USAGE:
    toast [OPTIONS] [--] [TASKS]...
[...]
```
Looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
