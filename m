From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clair: 4.0.4 -> 4.0.5
Date: Thu, 22 Apr 2021 08:10:20 +0000
Message-ID: <120165.r641900787@nixpkgs.nixlore.dev>
In-Reply-To: <120165@nixpkgs.nixlore.dev>
References: <120165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120165#pullrequestreview-641900787
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/120165#issuecomment-824634984)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-120165]$ ./results/clair/bin/clair -h
Usage of ./results/clair/bin/clair:
  -conf value
        The file system path to Clair's config file.
[...]]
```

Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
