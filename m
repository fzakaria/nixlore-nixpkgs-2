From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grype: 0.24.0 -> 0.26.1
Date: Sat, 11 Dec 2021 09:01:14 +0000
Message-ID: <149210.r829514693@nixpkgs.nixlore.dev>
In-Reply-To: <149210@nixpkgs.nixlore.dev>
References: <149210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149210#pullrequestreview-829514693
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/149210#issuecomment-991558267)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-149210]$ ./results/grype/bin/grype -h
A vulnerability scanner for container images, filesystems, and SBOMs.

Supports the following image sources:
[...]
```

Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
