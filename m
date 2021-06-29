From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] macchina: 0.8.21 -> 0.9.2
Date: Tue, 29 Jun 2021 12:18:55 +0000
Message-ID: <128612.r694957159@nixpkgs.nixlore.dev>
In-Reply-To: <128612@nixpkgs.nixlore.dev>
References: <128612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128612#pullrequestreview-694957159
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/128612#issuecomment-870547977)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-128612]$ ./results/macchina/bin/macchina 
                                                                                                                
        a8888b.         ╭ Hydrogen ──────────────────────────────────────────────────────────────╮              
       d888888b.        │ Host        -  fabaff@nix01-builder                                    │              
       8P"YP"Y88        │ Machine     -  RHEL 7.0.0 PC (i440FX + PIIX, 1996)                     │              
       8|o||o|88        │ Kernel      -  Linux 5.10.40                                           │              
       8'    .88        │ Distro      -  NixOS 21.11pre295280.fa0326ce523 (Porcupine)
```

Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
