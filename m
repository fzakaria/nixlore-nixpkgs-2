From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grype: 0.10.2 -> 0.11.0
Date: Mon, 26 Apr 2021 07:08:58 +0000
Message-ID: <120678.r644326948@nixpkgs.nixlore.dev>
In-Reply-To: <120678@nixpkgs.nixlore.dev>
References: <120678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120678#pullrequestreview-644326948
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/120678#issuecomment-826567984)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-120678]$ ./results/grype/bin/grype -h

Supports the following image sources:
    grype yourrepo/yourimage:tag     defaults to using images from a Docker daemon
[...]                       
```

Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
