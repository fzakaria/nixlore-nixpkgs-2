From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitty: init at 0.3.0
Date: Mon, 06 Sep 2021 22:16:51 +0000
Message-ID: <136940.r747434175@nixpkgs.nixlore.dev>
In-Reply-To: <136940@nixpkgs.nixlore.dev>
References: <136940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136940#pullrequestreview-747434175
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
- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/136940#issuecomment-913871172)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-136940]$ ./results/gitty/bin/gitty -h
Usage of ./results/gitty/bin/gitty:
  -all-projects
    	Retrieve information for all source repositories
  -max-branch-age int
[...]
```

Looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
