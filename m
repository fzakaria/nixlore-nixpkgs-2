From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ncspot: 0.7.1 -> 0.7.2
Date: Sat, 29 May 2021 16:05:48 +0000
Message-ID: <124823.r671756708@nixpkgs.nixlore.dev>
In-Reply-To: <124823@nixpkgs.nixlore.dev>
References: <124823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124823#pullrequestreview-671756708
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/124823#issuecomment-850851910)
- [ ] all depending packages build
- [x] tested on x86_64
```bash
...ew/pr-124823-1]$ ./results/ncspot/bin/ncspot -h
ncspot 0.7.2
Henrik Friedrichsen <henrik@affekt.org> and contributors
cross-platform ncurses Spotify client
[...]
```
Change looks good to me. TUI works.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
