From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mask: init at 0.11.0
Date: Thu, 09 Sep 2021 08:09:19 +0000
Message-ID: <137150.r750018538@nixpkgs.nixlore.dev>
In-Reply-To: <137150@nixpkgs.nixlore.dev>
References: <137150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137150#pullrequestreview-750018538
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
- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/137150#issuecomment-915860459)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-137150]$ ./results/mask/bin/mask 
WARNING: no maskfile.md found
error: 'mask' requires a subcommand, but one was not provided
[...]
```

Looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
