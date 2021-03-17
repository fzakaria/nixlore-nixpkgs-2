From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-shell: 0.2 -> 0.2.1
Date: Wed, 17 Mar 2021 22:20:19 +0000
Message-ID: <116640.r614833520@nixpkgs.nixlore.dev>
In-Reply-To: <116640@nixpkgs.nixlore.dev>
References: <116640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116640#pullrequestreview-614833520
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/116640#issuecomment-801477584)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-116640]$ ./results/nixos-shell/bin/nixos-shell /home/nix-pkg/vm.nix             
[...]
nixos login: QEMU: Terminated
```

Update looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
