From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tagutil: init at 3.1
Date: Wed, 18 Aug 2021 23:18:06 +0000
Message-ID: <134117.r733427262@nixpkgs.nixlore.dev>
In-Reply-To: <134117@nixpkgs.nixlore.dev>
References: <134117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134117#pullrequestreview-733427262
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
- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/134117#issuecomment-901489791)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-134117]$ ./results/tagutil/bin/tagutil -h
tagutil v3.1

usage: tagutil [OPTION]... [ACTION:ARG]... [FILE]...
Modify or display music file's tag.
[...]
```

Looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
