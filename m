From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockle: 0.3.11 -> 0.3.13
Date: Fri, 23 Apr 2021 12:58:45 +0000
Message-ID: <120327.r643268521@nixpkgs.nixlore.dev>
In-Reply-To: <120327@nixpkgs.nixlore.dev>
References: <120327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120327#pullrequestreview-643268521
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/120327#issuecomment-825639606)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-120327]$ ./results/dockle/bin/dockle -h
NAME:
  dockle - Container Image Linter for Security, Helping build the Best-Practice Docker Image, Easy to start
USAGE:
  dockle [options] image_name
[...]                       
```

Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
