From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] Bump gcc to gcc10 and binutils to 2.34
Date: Sat, 26 Dec 2020 22:04:14 +0000
Message-ID: <89793.c751400605@nixpkgs.nixlore.dev>
In-Reply-To: <89793@nixpkgs.nixlore.dev>
References: <89793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89793#issuecomment-751400605
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good news, after ~4 hours of compile time it does boot and seems to work great:

```
 ~  cat /proc/version                     Sat 26 Dec 2020 10:03:19 PM UTC
Linux version 5.10.2 (nixbld@localhost) (gcc (GCC) 10.2.0, GNU ld (GNU Binutils) 2.34) #1-NixOS SMP Mon Dec 21 12:30:08 UTC 2020
```
