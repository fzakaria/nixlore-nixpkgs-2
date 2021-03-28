From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sipvicious: 0.3.2 -> 0.3.3
Date: Sun, 28 Mar 2021 00:24:35 +0000
Message-ID: <117837.r622710563@nixpkgs.nixlore.dev>
In-Reply-To: <117837@nixpkgs.nixlore.dev>
References: <117837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117837#pullrequestreview-622710563
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/117837#issuecomment-808822362)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-117837]$ ./results/sipvicious/bin/sipvicious_svmap 
Usage: sipvicious_svmap [options] host1 host2 hostrange
Scans for SIP devices on a given network
```

Update looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
