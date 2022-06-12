From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hwatch: init at 0.3.6
Date: Sun, 12 Jun 2022 16:34:31 +0000
Message-ID: <177188.r1003643499@nixpkgs.nixlore.dev>
In-Reply-To: <177188@nixpkgs.nixlore.dev>
References: <177188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177188#pullrequestreview-1003643499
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
- [x] package builds (see hhttps://github.com/NixOS/nixpkgs/pull/177188#issuecomment-1153227168)
- [ ] all depending packages build
- [x] tested on x86_64
```bash
...iew/pr-177188]$ ./results/hwatch/bin/hwatch 
error: The following required arguments were not provided:
    <command>...
[...]
```
Looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
