From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockle: 0.3.14 -> 0.3.15
Date: Thu, 10 Jun 2021 18:34:18 +0000
Message-ID: <126499.r681125342@nixpkgs.nixlore.dev>
In-Reply-To: <126499@nixpkgs.nixlore.dev>
References: <126499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126499#pullrequestreview-681125342
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/126499#issuecomment-858882391)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-126499]$ ./results/dockle/bin/dockle 
2021-06-10T20:33:38.536+0200    INFO    "dockle" requires at least 1 argument or --input option.
NAME:
  dockle - Container Image Linter for Security, Helping build the Best-Practice Docker Image, Easy to start
USAGE:
  dockle [options] image_name
VERSION:
  0.3.15
OPTIONS:
[...]
```

Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
