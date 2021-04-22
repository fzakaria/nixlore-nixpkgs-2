From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grype: 0.9.0 -> 0.10.2
Date: Thu, 22 Apr 2021 11:21:08 +0000
Message-ID: <120197.r642077389@nixpkgs.nixlore.dev>
In-Reply-To: <120197@nixpkgs.nixlore.dev>
References: <120197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120197#pullrequestreview-642077389
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/120197#issuecomment-824753115)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-120197]$ ./results/grype/bin/grype -h

Supports the following image sources:
    grype yourrepo/yourimage:tag     defaults to using images from a Docker daemon
[...]                       
```

Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
