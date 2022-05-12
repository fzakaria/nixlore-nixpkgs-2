From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.name-that-hash: init at 1.10
Date: Thu, 12 May 2022 09:00:42 +0000
Message-ID: <172296.r970502630@nixpkgs.nixlore.dev>
In-Reply-To: <172296@nixpkgs.nixlore.dev>
References: <172296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172296#pullrequestreview-970502630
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
- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/172296#issuecomment-11247155896)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-172296]$ ./results/nth/bin/nth 
Usage:  [OPTIONS]

  Name That Hash - Instantly name the type of any hash!
[...]
```
Looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
