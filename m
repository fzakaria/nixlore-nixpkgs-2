From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] calc: 2.12.8.1 -> 2.12.8.2
Date: Sun, 21 Feb 2021 10:20:38 +0000
Message-ID: <113890.r594826755@nixpkgs.nixlore.dev>
In-Reply-To: <113890@nixpkgs.nixlore.dev>
References: <113890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113890#pullrequestreview-594826755
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/113890#issuecomment-782833260)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-113890]$ ./results/calc/bin/calc 
C-style arbitrary precision calculator (version 2.12.8.2)
Calc is open software. For license details type:  help copyright
[Type "exit" to exit, or "help" for help.]

; 4^3
        64
[...]     
```

Looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
