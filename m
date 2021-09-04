From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.rstcheck: init at 3.3.1
Date: Sat, 04 Sep 2021 09:58:23 +0000
Message-ID: <136209.r746558210@nixpkgs.nixlore.dev>
In-Reply-To: <136209@nixpkgs.nixlore.dev>
References: <136209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136209#pullrequestreview-746558210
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
- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/136209#issuecomment-912945080)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-136209]$ ./results/python38Packages.rstcheck/bin/rstcheck --version
rstcheck 3.3.1
```

Looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
