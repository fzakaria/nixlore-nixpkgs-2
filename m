From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Linux kernel updates 2023-02-22
Date: Wed, 22 Feb 2023 22:20:44 +0000
Message-ID: <217699.c1440889212@nixpkgs.nixlore.dev>
In-Reply-To: <217699@nixpkgs.nixlore.dev>
References: <217699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217699#issuecomment-1440889212
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`linux/hardened/patches/6.1: 6.1.11-hardened1 -> 6.1.12-hardened1
`

```
cat /proc/version                                                                14.1s  Wed 22 Feb 2023 04:20:12 PM CST
Linux version 6.1.12-hardened1 (nixbld@localhost) (gcc (GCC) 12.2.0, GNU ld (GNU Binutils) 2.40) #1-NixOS SMP PREEMPT_DYNAMIC`
```

Builds and boots
