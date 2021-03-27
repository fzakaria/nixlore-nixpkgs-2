From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codeql: 2.4.6 -> 2.5.0
Date: Sat, 27 Mar 2021 08:56:26 +0000
Message-ID: <117763.r622633356@nixpkgs.nixlore.dev>
In-Reply-To: <117763@nixpkgs.nixlore.dev>
References: <117763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117763#pullrequestreview-622633356
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/117763#issuecomment-808694580)
- [ ] all depending packages build
- [x] tested on x86_64
```bash
...ew/pr-117763]$ ./results/codeql/bin/codeql query
Usage: codeql query <command> <argument>...
Compile and execute QL code.
Commands:
  compile    Compile or check QL code.
[...]
```
Update looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
