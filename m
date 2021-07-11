From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitui: 0.16.1 -> 0.16.2
Date: Sun, 11 Jul 2021 08:49:22 +0000
Message-ID: <129895.r703563162@nixpkgs.nixlore.dev>
In-Reply-To: <129895@nixpkgs.nixlore.dev>
References: <129895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129895#pullrequestreview-703563162
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/129895#issuecomment-877763954)
- [ ] all depending packages build
- [x] tested on x86_64
```bash
...ew/pr-129895]$ ./results/gitui/bin/gitui -h
gitui 0.16.2
Stephan Dilly <dilly.stephan@gmail.com>
blazing fast terminal-ui for git
[...]
```
Change looks good to me. TUI works.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
