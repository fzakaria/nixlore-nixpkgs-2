From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calc: 2.12.9.1 -> 2.13.0.1
Date: Thu, 22 Apr 2021 08:14:18 +0000
Message-ID: <120159.r641904518@nixpkgs.nixlore.dev>
In-Reply-To: <120159@nixpkgs.nixlore.dev>
References: <120159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120159#pullrequestreview-641904518
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/120159#issuecomment-824636992)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-120159]$ ./results/calc/bin/calc 
C-style arbitrary precision calculator (version 2.13.0.1)
Calc is open software. For license details type:  help copyright
[Type "exit" to exit, or "help" for help.]

; 4**4
        256
```

Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
