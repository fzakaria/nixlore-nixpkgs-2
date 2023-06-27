From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] frogmouth: 0.6.0 -> 0.7.0
Date: Tue, 27 Jun 2023 19:49:30 +0000
Message-ID: <240135.r1501738228@nixpkgs.nixlore.dev>
In-Reply-To: <240135@nixpkgs.nixlore.dev>
References: <240135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240135#pullrequestreview-1501738228
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/240135#issuecomment-1610116854)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-240135-1]$ ./results/frogmouth/bin/frogmouth -h
usage: frogmouth [-h] [-v] [file ...]

Frogmouth -- A Markdown viewer for the terminal.
[...]
```

Change looks good to me. TUI works.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
