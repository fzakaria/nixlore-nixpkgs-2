From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] macchina: 0.9.2 -> 1.0.0
Date: Sun, 22 Aug 2021 06:59:37 +0000
Message-ID: <135200.r735545818@nixpkgs.nixlore.dev>
In-Reply-To: <135200@nixpkgs.nixlore.dev>
References: <135200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135200#pullrequestreview-735545818
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/135200#issuecomment-903223619)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-135200]$ ./results/macchina/bin/macchina 
                                                                                
        a8888b.         ╭ Hydrogen ────────────────────────────────────────────────────────╮
       d888888b.        │ Host        -  fabaff@nixos                                      │
       8P"YP"Y88        │ Machine     -  QEMU Standard PC (Q35 + ICH9, 2009) pc-q35-5.1    │
       8|o||o|88        │ Kernel      -  Linux 5.10.57                                     │
[...]
```

Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
