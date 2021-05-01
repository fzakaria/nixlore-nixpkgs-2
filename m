From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] macchina: 0.6.9 -> 0.7.2
Date: Sat, 01 May 2021 11:04:44 +0000
Message-ID: <121316.r649778759@nixpkgs.nixlore.dev>
In-Reply-To: <121316@nixpkgs.nixlore.dev>
References: <121316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121316#pullrequestreview-649778759
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/121316#issuecomment-830613467)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-121316]$ ./results/macchina/bin/macchina 
                                                                                                                                                                                                                                                                                     
        a8888b.         ╭ Hydrogen ──────────────────────────────────────────────────────╮                                                                                                                                                                                           
       d888888b.        │                                                                │                                                                                                                                                                                           
       8P"YP"Y88        │ Host      —  fabaff@nixos-x86-64                               │                                                                                                                                                                                           
       8|o||o|88        │ Machine   —  QEMU Standard PC (Q35 + ICH9, 2009) pc-q35-5.1    │                                                                                                                                                                                           
       8'    .88        │ Kernel    —  Linux 5.10.27                                     │                                                                                                                                                                                           
       8`._.' Y8.       │ Distro    —  NixOS 21.05pre285574.8e4fe32876c (Okapi)          │                                                                                                                                                                                           
[...]                
```

Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
