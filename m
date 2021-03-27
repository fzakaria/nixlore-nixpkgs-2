From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calc: 2.12.9.0 -> 2.12.9.1
Date: Sat, 27 Mar 2021 08:32:46 +0000
Message-ID: <117760.r622632116@nixpkgs.nixlore.dev>
In-Reply-To: <117760@nixpkgs.nixlore.dev>
References: <117760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117760#pullrequestreview-622632116
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/117760#issuecomment-808690329)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-117760]$ ./results/calc/bin/calc 
C-style arbitrary precision calculator (version 2.12.9.1)
Calc is open software. For license details type:  help copyright
[Type "exit" to exit, or "help" for help.]

; 4*4+4
        20
```

Update looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
