From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] macchina: 1.1.5 -> 1.1.6
Date: Sat, 18 Sep 2021 12:13:39 +0000
Message-ID: <138392.r758057644@nixpkgs.nixlore.dev>
In-Reply-To: <138392@nixpkgs.nixlore.dev>
References: <138392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138392#pullrequestreview-758057644
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/138392#issuecomment-922267541)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-138256]$ ./results/macchina/bin/macchina 
                                                                                                  
        a8888b.         ╭ Hydrogen ──────────────────────────────────────────────────────────────╮
       d888888b.        │ Host        -  fab@nix-builder                                         │
       8P"YP"Y88        │ Machine     -  RHEL 7.0.0 PC (i440FX + PIIX, 1996)                     │
[...]
```

Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
