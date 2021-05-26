From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] macchina: 0.8.1 -> 0.8.21
Date: Wed, 26 May 2021 07:35:11 +0000
Message-ID: <124438.r668687090@nixpkgs.nixlore.dev>
In-Reply-To: <124438@nixpkgs.nixlore.dev>
References: <124438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124438#pullrequestreview-668687090
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/124438#issuecomment-848539629)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-124438]$ ./results/macchina/bin/macchina 
                                                                                                                             
        a8888b.         ╭ Hydrogen ──────────────────────────────────────────────────────╮                                   
       d888888b.        │ Host      -  fabaff@nix-builder002                             │                                   
       8P"YP"Y88        │ Machine   -  QEMU Standard PC (Q35 + ICH9, 2009) pc-q35-5.1    │                                   
       8|o||o|88        │ Kernel    -  Linux 5.10.37                                     │                                   
       8'    .88        │ Distro    -  NixOS 21.05pre291486.900115a4f7f (Okapi)          │ 
[...]           
```

Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
