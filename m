From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hal-hardware-analyzer: 3.1.9 -> 3.2.5
Date: Mon, 08 Feb 2021 17:48:58 +0000
Message-ID: <112414.r585764483@nixpkgs.nixlore.dev>
In-Reply-To: <112414@nixpkgs.nixlore.dev>
References: <112414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112414#pullrequestreview-585764483
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package build (see https://github.com/NixOS/nixpkgs/pull/112414#issuecomment-775318137)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-112414]$ ./results/hal-hardware-analyzer/bin/hal -v
3.2.5
...ew/pr-112414]$ ./results/hal-hardware-analyzer/bin/hal -g
[...]
```

GUI is coming up. Looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
