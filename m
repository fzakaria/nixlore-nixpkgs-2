From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cloak: init at 0.2.0
Date: Fri, 24 Sep 2021 09:09:59 +0000
Message-ID: <139296.r762845213@nixpkgs.nixlore.dev>
In-Reply-To: <139296@nixpkgs.nixlore.dev>
References: <139296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139296#pullrequestreview-762845213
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
- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/139296#issuecomment-926470667)
- [ ] all depending packages build
- [x] tested on x86_64
```bash
...ew/pr-139296]$ ./results/cloak/bin/cloak help
cloak 0.2.0
Evans Murithi <murithievans80@gmail.com>
A Command Line OTP (One Time Password) Authenticator application.
[...]
```
Looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
