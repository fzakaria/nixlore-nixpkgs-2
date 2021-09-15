From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] macchina: 1.1.3 -> 1.1.4
Date: Wed, 15 Sep 2021 18:36:48 +0000
Message-ID: <138032.r755495635@nixpkgs.nixlore.dev>
In-Reply-To: <138032@nixpkgs.nixlore.dev>
References: <138032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138032#pullrequestreview-755495635
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/138032#issuecomment-920275861)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-138032]$ ./results/macchina/bin/macchina 
                                                                                                  
        a8888b.         ╭ Hydrogen ──────────────────────────────────────────────────────────────╮
       d888888b.        │ Host        -  fabaff@nixos                                            │
       8P"YP"Y88        │ Machine     -  RHEL 7.0.0 PC (i440FX + PIIX, 1996)                     │

[...]
```

Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
