From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nwipe: 0.30 -> 0.31
Date: Wed, 23 Jun 2021 06:59:55 +0000
Message-ID: <127817.r690277840@nixpkgs.nixlore.dev>
In-Reply-To: <127817@nixpkgs.nixlore.dev>
References: <127817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127817#pullrequestreview-690277840
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/127817#issuecomment-866581530)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-127817]$ ./results/nwipe/bin/nwipe
[2021/06/23 08:58:44]    info: nwipe 0.31
[2021/06/23 08:58:44]    info: Linux version 5.10.40 (nixbld@localhost) (gcc (G
                               CC) 10.3.0, GNU ld (GNU Binutils) 2.35.1) #1-Ni
                               xOS SMP Wed May 26 10:06:57 UTC 2021
[2021/06/23 08:58:45]    info: Storage devices not found. Nwipe should be run as root or sudo/su, i.e sudo nwipe etc
```

Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
