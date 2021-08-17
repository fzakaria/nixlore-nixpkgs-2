From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] disfetch: 2.10 -> 2.12
Date: Tue, 17 Aug 2021 10:03:10 +0000
Message-ID: <134389.r731571294@nixpkgs.nixlore.dev>
In-Reply-To: <134389@nixpkgs.nixlore.dev>
References: <134389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134389#pullrequestreview-731571294
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/134389#issuecomment-900161945)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-134389]$ ./results/disfetch/bin/disfetch 
       \\    \\  //      WE | fabaff @ nix-test004
        \\    \\//       RD | OS:        nixos 21.11 (porcupine)
    ::::://====\\  //    GN | KERNEL:    5.10.57
       ///      \\//     YW | ARCH:      x86_64
[...]
```

Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
