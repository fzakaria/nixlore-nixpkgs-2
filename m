From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] btop: 1.0.16 -> 1.0.18
Date: Tue, 19 Oct 2021 21:12:16 +0000
Message-ID: <142249.r783790809@nixpkgs.nixlore.dev>
In-Reply-To: <142249@nixpkgs.nixlore.dev>
References: <142249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142249#pullrequestreview-783790809
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/142249#issuecomment-947107385)
- [ ] all depending packages build
- [x] tested on x86_64
```bash
...ew/pr-142053]$ ./results/btop/bin/btop -h
usage: btop [-h] [-v] [-/+t] [-p <id>] [--utf-force] [--debug]
[...]
```
Change looks good to me. TUI works.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
