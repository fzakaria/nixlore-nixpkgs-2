From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] watchexec: 1.15.0 -> 1.15.1
Date: Sat, 17 Apr 2021 21:36:29 +0000
Message-ID: <119752.r638276614@nixpkgs.nixlore.dev>
In-Reply-To: <119752@nixpkgs.nixlore.dev>
References: <119752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119752#pullrequestreview-638276614
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/119752#issuecomment-821890837)
- [ ] all depending packages build
- [x] tested on x86_64
```bash
...ew/pr-119752]$ ./results/watchexec/bin/watchexec --help
watchexec 1.15.1
Execute commands when watched files change

USAGE:
    watchexec [FLAGS] [OPTIONS] <command>...
[...]
```
Chage looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
