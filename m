From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lazygit: 0.27.3 -> 0.28.1
Date: Mon, 26 Apr 2021 13:12:48 +0000
Message-ID: <120732.r644654003@nixpkgs.nixlore.dev>
In-Reply-To: <120732@nixpkgs.nixlore.dev>
References: <120732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120732#pullrequestreview-644654003
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/120732#issuecomment-826823964)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-120732]$ ./results/lazygit/bin/lazygit -h
lazygit

  Flags: 
    -h --help               Displays help with available flag, subcommand, and positional value parameters.
[...]                       
```

Change looks good to me. TUI works.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
