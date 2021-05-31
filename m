From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bpytop: 1.0.65 -> 1.0.66
Date: Mon, 31 May 2021 15:41:45 +0000
Message-ID: <125074.r672417015@nixpkgs.nixlore.dev>
In-Reply-To: <125074@nixpkgs.nixlore.dev>
References: <125074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125074#pullrequestreview-672417015
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/125074#issuecomment-851566542)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-125074]$ ./results/bpytop/bin/bpytop -v
bpytop version: 1.0.66
psutil version: 5.8.0
```

Change looks good to me. TUI works.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
