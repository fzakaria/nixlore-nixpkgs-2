From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whatweb: init at 0.5.5
Date: Wed, 06 Apr 2022 11:00:14 +0000
Message-ID: <166870.r933288624@nixpkgs.nixlore.dev>
In-Reply-To: <166870@nixpkgs.nixlore.dev>
References: <166870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166870#pullrequestreview-933288624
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
- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/166870#issuecomment-1090135847)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
..ew/pr-166870]$ ./results/whatweb/bin/whatweb 

.$$$     $.                                   .$$$     $.
$$$$     $$. .$$$  $$$ .$$$$$$.  .$$$$$$$$$$. $$$$     $$. .$$$$$$$. .$$$$$$.
$ $$     $$$ $ $$  $$$ $ $$$$$$. $$$$$ $$$$$$ $ $$     $$$ $ $$   $$ $ $$$$$$.
[...]
```

Looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
