From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] powerline-go: 1.20.0 -> 1.21.0
Date: Sun, 21 Feb 2021 13:07:07 +0000
Message-ID: <113862.r594839626@nixpkgs.nixlore.dev>
In-Reply-To: <113862@nixpkgs.nixlore.dev>
References: <113862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113862#pullrequestreview-594839626
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/113862#issuecomment-782855225)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-113862]$ ./results/powerline-go/bin/powerline-go -h
Usage of ./results/powerline-go/bin/powerline-go:
  -alternate-ssh-icon
         Show the older, original icon for SSH connections
[...]     
```

Looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
