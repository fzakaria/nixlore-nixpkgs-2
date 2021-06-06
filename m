From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lazygit: 0.28.1 -> 0.28.2
Date: Sun, 06 Jun 2021 09:24:41 +0000
Message-ID: <125892.r676845427@nixpkgs.nixlore.dev>
In-Reply-To: <125892@nixpkgs.nixlore.dev>
References: <125892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125892#pullrequestreview-676845427
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/125892#issuecomment-855359833)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-125892]$ ./results/lazygit/bin/lazygit -h
lazygit

  Flags: 
    -h --help               Displays help with available flag, subcommand, and positional value parameters.
[...]
```

Change looks good to me. TUI works.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
