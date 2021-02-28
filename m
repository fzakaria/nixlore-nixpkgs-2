From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubectx: 0.9.2 -> 0.9.3
Date: Sun, 28 Feb 2021 15:24:14 +0000
Message-ID: <114668.r600271243@nixpkgs.nixlore.dev>
In-Reply-To: <114668@nixpkgs.nixlore.dev>
References: <114668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114668#pullrequestreview-600271243
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/114668#issuecomment-787468631)
- [ ] all depending packages build
- [x] tested on x86_64
```bash
...ew/pr-114668]$  ./results/kubectx/bin/kubectx -h
USAGE:
  kubectx                       : list the contexts
  kubectx <NAME>                : switch to context <NAME>
  kubectx -                     : switch to the previous context
[...]
```
Update looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
