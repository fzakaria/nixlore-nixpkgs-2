From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nosqli: 0.5.2 -> 0.5.4
Date: Sun, 07 Nov 2021 10:03:31 +0000
Message-ID: <144487.r799518676@nixpkgs.nixlore.dev>
In-Reply-To: <144487@nixpkgs.nixlore.dev>
References: <144487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144487#pullrequestreview-799518676
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/144487#issuecomment-962582134)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-144487]$ ./results/nosqli/bin/nosqli 
NoSQLInjector is a CLI tool for testing Datastores that 
do not depend on SQL as a query language. 
[...]
```

Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
