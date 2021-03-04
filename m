From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] disfetch: 1.18 -> 1.20
Date: Thu, 04 Mar 2021 15:16:13 +0000
Message-ID: <115086.r604213700@nixpkgs.nixlore.dev>
In-Reply-To: <115086@nixpkgs.nixlore.dev>
References: <115086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115086#pullrequestreview-604213700
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/115086#issuecomment-790678526)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-115086]$ GITHUB_TOKEN=8b4c2a12baea2cc66f255c116a1d916d3cad9166 nixpkgs-review post-result
Posting result comment on https://github.com/NixOS/nixpkgs/pull/115086

[nix-shell:~/.cache/nixpkgs-review/pr-115086]$ ./results/disfetch/bin/disfetch -h
       \\    \\  //      WE | fab @ nixos-builder002
        \\    \\//       RD | OS:        nixos 21.05 (okapi)
    ::::://====\\  //    GN | KERNEL:    5.4.99
       ///      \\//     YW | ARCH:      x86_64
  """"//\\      ///""""  BE | UPTIME:    3 days 7 hours 20 minutes
     //  \\====//:::::   MA | PACKAGES:  642
        //\\    \\       CN | SHELL:     bash
       //  \\    \\      BK | 
```

Update looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
