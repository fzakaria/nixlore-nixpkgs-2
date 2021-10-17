From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terragrunt: 0.33.0 -> 0.35.1
Date: Sun, 17 Oct 2021 08:18:52 +0000
Message-ID: <141532.r781421508@nixpkgs.nixlore.dev>
In-Reply-To: <141532@nixpkgs.nixlore.dev>
References: <141532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141532#pullrequestreview-781421508
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/141532#issuecomment-945071347)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-141532]$ ./results/terragrunt/bin/terragrunt 
DESCRIPTION:
   terragrunt - Terragrunt is a thin wrapper for Terraform that provides extra tools for working with multiple
[...]
```

Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
