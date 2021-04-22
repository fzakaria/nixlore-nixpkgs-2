From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codeql: 2.5.0 -> 2.5.2
Date: Thu, 22 Apr 2021 08:30:08 +0000
Message-ID: <120171.r641919999@nixpkgs.nixlore.dev>
In-Reply-To: <120171@nixpkgs.nixlore.dev>
References: <120171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120171#pullrequestreview-641919999
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/120171#issuecomment-824648584)
- [ ] all depending packages build
- [x] tested on x86_64
```bash
...ew/pr-120171]$ ./results/codeql/bin/codeql -h
Usage: codeql <command> <argument>...
Create and query CodeQL databases, or work with the QL language.
[...]
```
Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
