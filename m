From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghq: 1.1.6 -> 1.1.7
Date: Sun, 28 Feb 2021 17:49:03 +0000
Message-ID: <114656.r600283891@nixpkgs.nixlore.dev>
In-Reply-To: <114656@nixpkgs.nixlore.dev>
References: <114656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114656#pullrequestreview-600283891
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/114656#issuecomment-787490629)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-114656]$ ./results/ghq/bin/ghq -v
ghq version 1.1.7 (rev:HEAD)
...ew/pr-114656]$ ./results/ghq/bin/ghq list
github.com/nix-pkg/test
```

Update looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
