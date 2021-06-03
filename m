From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ncspot: 0.7.2 -> 0.7.3
Date: Thu, 03 Jun 2021 07:30:05 +0000
Message-ID: <125441.r674961705@nixpkgs.nixlore.dev>
In-Reply-To: <125441@nixpkgs.nixlore.dev>
References: <125441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125441#pullrequestreview-674961705
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/125441#issuecomment-853644879)
- [ ] all depending packages build
- [x] tested on x86_64
```bash
...ew/pr-125441]$ ./results/ncspot/bin/ncspot -h
ncspot 0.7.3
Henrik Friedrichsen <henrik@affekt.org> and contributors
cross-platform ncurses Spotify client

USAGE:
    ncspot [OPTIONS]
[...]
```
Change looks good to me. TUI works.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
