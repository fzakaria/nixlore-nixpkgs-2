From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calc: 2.12.7.2 -> 2.12.7.6
Date: Sat, 06 Feb 2021 11:45:08 +0000
Message-ID: <112107.r584869278@nixpkgs.nixlore.dev>
In-Reply-To: <112107@nixpkgs.nixlore.dev>
References: <112107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112107#pullrequestreview-584869278
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package build (see https://github.com/NixOS/nixpkgs/pull/112107#issuecomment-774459785)
- [ ] all depending packages build
- [x] library tested on x86_64

```bash
...ew/pr-112107]$ ./results/calc/bin/calc 
C-style arbitrary precision calculator (version 2.12.7.6)
Calc is open software. For license details type:  help copyright
[Type "exit" to exit, or "help" for help.]

; 4+4
        8
```

Looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
