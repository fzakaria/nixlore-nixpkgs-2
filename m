From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gosec: 2.6.1 -> 2.7.0
Date: Thu, 04 Mar 2021 20:46:09 +0000
Message-ID: <115100.r604543525@nixpkgs.nixlore.dev>
In-Reply-To: <115100@nixpkgs.nixlore.dev>
References: <115100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115100#pullrequestreview-604543525
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/115100#issuecomment-790928992)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-115100]$ ./results/gosec/bin/gosec -h

gosec - Golang security checker

gosec analyzes Go source code to look for common programming mistakes that
can lead to security problems.

VERSION: 2.7.0
GIT TAG: v2.7.0
BUILD DATE: unknown
[...]
```

Update looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
