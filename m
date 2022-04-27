From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snazy: init at 0.4.0
Date: Wed, 27 Apr 2022 20:26:49 +0000
Message-ID: <170595.r955498851@nixpkgs.nixlore.dev>
In-Reply-To: <170595@nixpkgs.nixlore.dev>
References: <170595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170595#pullrequestreview-955498851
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
- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/170595#issuecomment-1111445805)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-170595]$ ./results/snazy/bin/snazy -h
snazy 0.4.0

USAGE:
    snazy [OPTIONS]
[...]
```

Looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
