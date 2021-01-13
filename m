From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluxcd: 0.5.0 -> 0.5.9
Date: Wed, 13 Jan 2021 10:40:02 +0000
Message-ID: <109260.r567094144@nixpkgs.nixlore.dev>
In-Reply-To: <109260@nixpkgs.nixlore.dev>
References: <109260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109260#pullrequestreview-567094144
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package build (see https://github.com/NixOS/nixpkgs/pull/109260#issuecomment-759361320)
- [ ] all depending packages build
- [x] executables tested on x86_64

```bash
...r-109260/results]$ ./fluxcd/bin/flux
Command line utility for assembling Kubernetes CD pipelines the GitOps way.

Usage:
  flux [command]

Examples:
  # Check prerequisites
[...]
```

Looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
