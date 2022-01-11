From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grype: 0.30.0 -> 0.31.1
Date: Tue, 11 Jan 2022 17:23:19 +0000
Message-ID: <154604.r849509253@nixpkgs.nixlore.dev>
In-Reply-To: <154604@nixpkgs.nixlore.dev>
References: <154604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154604#pullrequestreview-849509253
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/154604#issuecomment-1010188876)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-154604]$ ./results/grype/bin/grype 
A vulnerability scanner for container images, filesystems, and SBOMs.

Supports the following image sources:
[...]
```

Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
