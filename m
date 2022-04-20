From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] addlicense: init at 1.0.0
Date: Wed, 20 Apr 2022 20:43:55 +0000
Message-ID: <169451.r947741727@nixpkgs.nixlore.dev>
In-Reply-To: <169451@nixpkgs.nixlore.dev>
References: <169451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169451#pullrequestreview-947741727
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
- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/169451#issuecomment-1104438164)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-169451]$ ./results/addlicense/bin/addlicense 
Usage: addlicense [flags] pattern [pattern ...]
[...]
```

Looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
