From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] witness: 0.1.7 -> 0.1.8
Date: Tue, 17 May 2022 13:27:15 +0000
Message-ID: <173386.r975471144@nixpkgs.nixlore.dev>
In-Reply-To: <173386@nixpkgs.nixlore.dev>
References: <173386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173386#pullrequestreview-975471144
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/173386#issuecomment-1128867277)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-173386]$ ./results/witness/bin/witness 
Collect and verify attestations about your build environments

Usage:
  witness [command]
[...]
```

Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
