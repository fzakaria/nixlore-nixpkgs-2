From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] disfetch: 3.2 -> 3.3
Date: Mon, 24 Jan 2022 07:55:14 +0000
Message-ID: <156441.r860578584@nixpkgs.nixlore.dev>
In-Reply-To: <156441@nixpkgs.nixlore.dev>
References: <156441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156441#pullrequestreview-860578584
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/156441#issuecomment-1019807749)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-156441]$ ./results/disfetch/bin/disfetch 
       \\    \\  //      WE | fab @ nixpkg-builder
        \\    \\//       RD | OS:        nixos 22.05 (quokka)
    ::::://====\\  //    GN | KERNEL:    5.10.89
[...]
```

Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
