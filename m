From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jwt-cli: 5.0.2 -> 5.0.3
Date: Tue, 03 May 2022 21:50:36 +0000
Message-ID: <171451.r961128534@nixpkgs.nixlore.dev>
In-Reply-To: <171451@nixpkgs.nixlore.dev>
References: <171451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171451#pullrequestreview-961128534
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/171451#issuecomment-1116693805)
- [ ] all depending packages build
- [x] tested on x86_64
```bash
...ew/pr-171451]$ ./results/jwt-cli/bin/jwt 
jwt 5.0.3
Mike Engel <mike@mike-engel.com>, Corey McGregor <https://github.com/shousper>, Aaron Schaef
<https://github.com/atschaef>, Hugh Simpson <https://github.com/hughsimpson>
A super fast CLI tool to decode and encode JWTs built in Rust

USAGE:
    jwt <SUBCOMMAND>
[...]
```
Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
