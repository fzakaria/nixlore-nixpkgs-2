From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] macchina: 1.1.4 -> 1.1.5
Date: Fri, 17 Sep 2021 10:29:26 +0000
Message-ID: <138256.r757310179@nixpkgs.nixlore.dev>
In-Reply-To: <138256@nixpkgs.nixlore.dev>
References: <138256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138256#pullrequestreview-757310179
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/138256#issuecomment-921683815)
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
