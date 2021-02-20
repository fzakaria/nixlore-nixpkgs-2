From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clash: 1.3.5 -> 1.4.0
Date: Sat, 20 Feb 2021 19:40:17 +0000
Message-ID: <113818.r594779918@nixpkgs.nixlore.dev>
In-Reply-To: <113818@nixpkgs.nixlore.dev>
References: <113818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113818#pullrequestreview-594779918
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/113818#issuecomment-782738285)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-113818]$ ./results/clash/bin/clash -h
Usage of ./results/clash/bin/clash:
  -d string
        set configuration directory
  -ext-ctl string
[...]
```

Looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
