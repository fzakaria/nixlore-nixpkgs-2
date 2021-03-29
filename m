From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tre-command: 0.3.5 -> 0.3.6
Date: Mon, 29 Mar 2021 18:09:46 +0000
Message-ID: <117849.r623511108@nixpkgs.nixlore.dev>
In-Reply-To: <117849@nixpkgs.nixlore.dev>
References: <117849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117849#pullrequestreview-623511108
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/117849#issuecomment-809590021)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-117849]$ ./results/tre-command/bin/tre -l 1
.
├── report.md
├── results
├── build.nix
├── logs
├── shell.nix
└── nixpkgs
```

Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
