From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] disfetch: 2.13 -> 2.14
Date: Tue, 24 Aug 2021 06:57:30 +0000
Message-ID: <135499.r736859861@nixpkgs.nixlore.dev>
In-Reply-To: <135499@nixpkgs.nixlore.dev>
References: <135499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135499#pullrequestreview-736859861
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/135499#issuecomment-904373625)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-135499]$ ./results/disfetch/bin/disfetch 
       \\    \\  //      WE | fabaff @ nixos002
        \\    \\//       RD | OS:        nixos 21.11 (porcupine)
    ::::://====\\  //    GN | KERNEL:    5.10.57
[...]
```

Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
