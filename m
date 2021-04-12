From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix-du: 0.3.3 -> 0.3.4
Date: Mon, 12 Apr 2021 17:48:36 +0000
Message-ID: <119243.r633812973@nixpkgs.nixlore.dev>
In-Reply-To: <119243@nixpkgs.nixlore.dev>
References: <119243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119243#pullrequestreview-633812973
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/119243#issuecomment-818003332)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
..ew/pr-119243]$ ./results/nix-du/bin/nix-du
[...]
N1 -> N93;
N1 -> N94;
N1 -> N95;
N1 -> N96;
N1 -> N97;
}
```

Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
