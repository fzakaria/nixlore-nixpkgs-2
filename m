From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terragrunt: 0.35.20 -> 0.36.0
Date: Sun, 23 Jan 2022 20:25:15 +0000
Message-ID: <156322.r860367870@nixpkgs.nixlore.dev>
In-Reply-To: <156322@nixpkgs.nixlore.dev>
References: <156322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156322#pullrequestreview-860367870
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/156322#issuecomment-1019560106)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-156322]$ ./results/terragrunt/bin/terragrunt -h
DESCRIPTION:
   terragrunt - Terragrunt is a thin wrapper for Terraform that provides extra tools for working with multiple
[...]
```

Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
