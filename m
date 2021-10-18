From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] btop: 1.0.13 -> 1.0.16
Date: Mon, 18 Oct 2021 08:52:28 +0000
Message-ID: <142053.r781769389@nixpkgs.nixlore.dev>
In-Reply-To: <142053@nixpkgs.nixlore.dev>
References: <142053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142053#pullrequestreview-781769389
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/142053#issuecomment-945544712)
- [ ] all depending packages build
- [x] tested on x86_64
```bash
...ew/pr-142053]$ ./results/btop/bin/btop -h
usage: btop [-h] [-v] [-/+t] [-p <id>] [--utf-force] [--debug]
[...]
```
Change looks good to me. TUI works

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
