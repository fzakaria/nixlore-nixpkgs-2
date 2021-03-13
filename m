From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calc: 2.12.8.2 -> 2.12.9.0
Date: Sat, 13 Mar 2021 21:11:33 +0000
Message-ID: <116243.r611637786@nixpkgs.nixlore.dev>
In-Reply-To: <116243@nixpkgs.nixlore.dev>
References: <116243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116243#pullrequestreview-611637786
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/116243#issuecomment-798786167)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-116243]$ ./results/calc/bin/calc
C-style arbitrary precision calculator (version 2.12.9.0)
Calc is open software. For license details type:  help copyright
[Type "exit" to exit, or "help" for help.]

; 4^4-(16*sin(0.5))
        248.32919138233275199568
```

Update looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
