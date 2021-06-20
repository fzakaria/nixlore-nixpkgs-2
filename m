From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] disfetch: 1.22 -> 1.24
Date: Sun, 20 Jun 2021 08:28:43 +0000
Message-ID: <127527.r687881041@nixpkgs.nixlore.dev>
In-Reply-To: <127527@nixpkgs.nixlore.dev>
References: <127527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127527#pullrequestreview-687881041
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/127527#issuecomment-864518454)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-127527]$ ./results/disfetch/bin/disfetch -h
       \\    \\  //      WE | fabaff @ nix-builder1
        \\    \\//       RD | OS:        nixos 21.11 (porcupine)
    ::::://====\\  //    GN | KERNEL:    5.10.40
       ///      \\//     YW | ARCH:      x86_64
  """"//\\      ///""""  BE | UPTIME:    1 week 2 days 15 hours 40 minutes
     //  \\====//:::::   MA | PACKAGES:  113
        //\\    \\       CN | SHELL:     bash
       //  \\    \\      BK | 
```

Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
