From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] s3-credentials: init at 0.10
Date: Mon, 28 Mar 2022 07:02:08 +0000
Message-ID: <165909.r922690267@nixpkgs.nixlore.dev>
In-Reply-To: <165909@nixpkgs.nixlore.dev>
References: <165909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165909#pullrequestreview-922690267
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
- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/165909#issuecomment-1080271081)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-165909]$ ./results/python310Packages.s3-credentials/bin/s3-credentials --version
s3-credentials, version 0.10
```

Looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
