From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] macchina: 1.0.0 -> 1.1.3
Date: Mon, 06 Sep 2021 12:35:21 +0000
Message-ID: <136886.r747175211@nixpkgs.nixlore.dev>
In-Reply-To: <136886@nixpkgs.nixlore.dev>
References: <136886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136886#pullrequestreview-747175211
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/136886#issuecomment-913613959)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-136886]$ ./results/macchina/bin/macchina 
                                                                                                  
        a8888b.         ╭ Hydrogen ──────────────────────────────────────────────────────────────╮
       d888888b.        │ Host        -  fabaff@nix03391                                         │
       8P"YP"Y88        │ Machine     -  RHEL 8.0.0 PC (i440FX + PIIX, 1996)                     │
       8|o||o|88        │ Kernel      -  Linux 5.10.57                                           │
       8'    .88        │ Distro      -  NixOS 21.11 (Porcupine)                                 │
[...]
```

Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
