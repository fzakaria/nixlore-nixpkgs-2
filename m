From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] disfetch: 2.15 -> 3.2
Date: Tue, 11 Jan 2022 10:15:37 +0000
Message-ID: <154441.r848949898@nixpkgs.nixlore.dev>
In-Reply-To: <154441@nixpkgs.nixlore.dev>
References: <154441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154441#pullrequestreview-848949898
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/154441#issuecomment-1009802565)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-154441]$ ./results/disfetch/bin/disfetch 
       \\    \\  //      WE | fabaff @ nixpkgs-tester005
        \\    \\//       RD | OS:        nixos 22.05 (quokka)
    ::::://====\\  //    GN | KERNEL:    5.10.79
[...]
```

Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
