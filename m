From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] disfetch: 1.14 -> 1.18
Date: Sun, 28 Feb 2021 17:41:41 +0000
Message-ID: <114636.r600283317@nixpkgs.nixlore.dev>
In-Reply-To: <114636@nixpkgs.nixlore.dev>
References: <114636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114636#pullrequestreview-600283317
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/114636#issuecomment-787489714)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-114636]$ ./results/disfetch/bin/disfetch -h
       \\    \\  //      WE | fab @ nixos-builder002
        \\    \\//       RD | OS:        nixos 21.05 (okapi)
    ::::://====\\  //    GN | KERNEL:    5.4.99
       ///      \\//     YW | ARCH:      x86_64
  """"//\\      ///""""  BE | UPTIME:    2 days 5 hours 27 minutes
     //  \\====//:::::   MA | PACKAGES:  625
        //\\    \\       CN | SHELL:     bash
       //  \\    \\      BK | 

```

Update looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
