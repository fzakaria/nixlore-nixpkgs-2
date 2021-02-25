From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubectx: 0.9.1 -> 0.9.2
Date: Thu, 25 Feb 2021 14:12:58 +0000
Message-ID: <114345.r598605198@nixpkgs.nixlore.dev>
In-Reply-To: <114345@nixpkgs.nixlore.dev>
References: <114345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114345#pullrequestreview-598605198
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/114345#issuecomment-785922646)
- [ ] all depending packages build
- [x] tested on x86_64
```bash
...ew/pr-114345]$ ./results/kubectx/bin/kubectx -h
USAGE:
  kubectx                       : list the contexts
  kubectx <NAME>                : switch to context <NAME>
[...]
```
Looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
