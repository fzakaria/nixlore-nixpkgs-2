From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zellij: 0.12.0 -> 0.12.1
Date: Fri, 28 May 2021 16:48:45 +0000
Message-ID: <124763.r671483617@nixpkgs.nixlore.dev>
In-Reply-To: <124763@nixpkgs.nixlore.dev>
References: <124763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124763#pullrequestreview-671483617
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/124763#issuecomment-850540242)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-124763]$ ./results/zellij/bin/zellij -h
zellij 0.12.1

USAGE:
    zellij [FLAGS] [OPTIONS] [SUBCOMMAND]
[...]
```

Change looks good to me. TUI works.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
