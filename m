From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codeql: 2.4.3 -> 2.4.4
Date: Fri, 05 Mar 2021 07:53:13 +0000
Message-ID: <115082.r604881247@nixpkgs.nixlore.dev>
In-Reply-To: <115082@nixpkgs.nixlore.dev>
References: <115082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115082#pullrequestreview-604881247
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/115082#issuecomment-791230381)
- [ ] all depending packages build
- [x] tested on x86_64
```bash
...ew/pr-115082]$ ./results/codeql/bin/codeql -h
Usage: codeql <command> <argument>...
Create and query CodeQL databases, or work with the QL language.
[...]
```
Update looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
