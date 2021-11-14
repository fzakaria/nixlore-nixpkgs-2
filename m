From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lazygit: 0.30.1 -> 0.31.3
Date: Sun, 14 Nov 2021 16:26:04 +0000
Message-ID: <145937.r805491204@nixpkgs.nixlore.dev>
In-Reply-To: <145937@nixpkgs.nixlore.dev>
References: <145937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145937#pullrequestreview-805491204
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/145937#issuecomment-968321979)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-145937]$ ./results/lazygit/bin/lazygit -v
commit=, build date=, build source=nix, version=0.31.3, os=linux, arch=amd64
[...]
```

Change looks good to me. TUI works.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
