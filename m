From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] shot-scraper: init at 1.1.1
Date: Mon, 20 Mar 2023 08:30:50 +0000
Message-ID: <196974.r1348015027@nixpkgs.nixlore.dev>
In-Reply-To: <196974@nixpkgs.nixlore.dev>
References: <196974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196974#pullrequestreview-1348015027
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
- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/196974#issuecomment-1475806257)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-196974]$ ./results/shot-scraper/bin/shot-scraper 
Usage: shot-scraper shot [OPTIONS] URL
Try 'shot-scraper shot --help' for help.

Error: Missing argument 'URL'.
```
Looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
