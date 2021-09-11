From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dnscontrol: 3.11.0 -> 3.12.0
Date: Sat, 11 Sep 2021 16:24:46 +0000
Message-ID: <137396.r751930411@nixpkgs.nixlore.dev>
In-Reply-To: <137396@nixpkgs.nixlore.dev>
References: <137396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137396#pullrequestreview-751930411
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/137396#issuecomment-917433285)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-137396]$ ./results/dnscontrol/bin/dnscontrol -h
NAME:
   dnscontrol - dnscontrol is a compiler and DSL for managing dns zones
[...]
```

Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
