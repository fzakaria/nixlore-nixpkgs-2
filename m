From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bpytop: 1.0.50 -> 1.0.59
Date: Tue, 19 Jan 2021 07:16:20 +0000
Message-ID: <109888.r570957749@nixpkgs.nixlore.dev>
In-Reply-To: <109888@nixpkgs.nixlore.dev>
References: <109888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109888#pullrequestreview-570957749
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package build (see https://github.com/NixOS/nixpkgs/pull/109888#issuecomment-762649542)
- [ ] all depending packages build
- [x] executables tested on x86_64

```bash
...ew/pr-109888]$ ./results/bpytop/bin/bpytop -v
bpytop version: 1.0.59
psutil version: 5.8.0

[...]
```

Looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
