From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bpytop: 1.0.59 -> 1.0.61
Date: Fri, 29 Jan 2021 16:03:35 +0000
Message-ID: <111143.r579395248@nixpkgs.nixlore.dev>
In-Reply-To: <111143@nixpkgs.nixlore.dev>
References: <111143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111143#pullrequestreview-579395248
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package build (see https://github.com/NixOS/nixpkgs/pull/111143#issuecomment-769892525)
- [ ] all depending packages build
- [x] executables tested on x86_64

```bash
...ew/pr-111143]$ ./results/bpytop/bin/bpytop -v
bpytop version: 1.0.61
psutil version: 5.8.0
[...]
```

Looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
