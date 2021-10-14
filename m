From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockle: 0.4.2 -> 0.4.3
Date: Thu, 14 Oct 2021 06:46:27 +0000
Message-ID: <141525.r779366101@nixpkgs.nixlore.dev>
In-Reply-To: <141525@nixpkgs.nixlore.dev>
References: <141525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141525#pullrequestreview-779366101
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/141525#issuecomment-943043201)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-141525]$ ./results/dockle/bin/dockle 
2021-10-14T08:45:26.872+0200	INFO	"dockle" requires at least 1 argument or --input option.
NAME:
  dockle - Container Image Linter for Security, Helping build the Best-Practice Docker Image, Easy to start
USAGE:
  dockle [options] image_name
VERSION:
[...]
```

Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
