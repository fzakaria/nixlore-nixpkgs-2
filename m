From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grype: 0.8.0 -> 0.9.0
Date: Sat, 27 Mar 2021 14:02:19 +0000
Message-ID: <117779.r622652157@nixpkgs.nixlore.dev>
In-Reply-To: <117779@nixpkgs.nixlore.dev>
References: <117779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117779#pullrequestreview-622652157
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/117779#issuecomment-808737288)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-117779]$ ./results/grype/bin/grype -h

Supports the following image sources:
    grype yourrepo/yourimage:tag     defaults to using images from a Docker daemon
[...]
```

Update looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
