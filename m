From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ox: init at 0.2.7
Date: Sun, 07 Feb 2021 12:32:05 +0000
Message-ID: <112263.r585009284@nixpkgs.nixlore.dev>
In-Reply-To: <112263@nixpkgs.nixlore.dev>
References: <112263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112263#pullrequestreview-585009284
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
- [x] package build (see https://github.com/NixOS/nixpkgs/pull/112263#issuecomment-774665674)
- [ ] all depending packages build
- [x] tested on x86_64
```bash
...ew/pr-112263]$ ./results/ox/bin/ox -h
Ox 0.2.7
Author: Luke <https://github.com/curlpipe>
An independent Rust powered text editor
```
Looks good to me. The naming could lead to a discussion as it could conflict with Ox, programming language. Ox is not Open Source, thus is only a minor issue.

Looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
