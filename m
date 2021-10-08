From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grype: 0.19.0 -> 0.22.0
Date: Fri, 08 Oct 2021 17:21:59 +0000
Message-ID: <141002.r775253373@nixpkgs.nixlore.dev>
In-Reply-To: <141002@nixpkgs.nixlore.dev>
References: <141002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141002#pullrequestreview-775253373
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/141002#issuecomment-938906868)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-141002]$ ./results/grype/bin/grype 
Error: 
Usage:
  grype [IMAGE] [flags]
  grype [command]
[...]
```

Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
