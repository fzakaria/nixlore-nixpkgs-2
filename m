From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_[staging]_binutils:_2.35.1_=E2=86=92_2.35.2?=
Date: Mon, 18 Oct 2021 15:35:39 +0000
Message-ID: <142012.c945901246@nixpkgs.nixlore.dev>
In-Reply-To: <142012@nixpkgs.nixlore.dev>
References: <142012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142012#issuecomment-945901246
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
 ~  cat /proc/version                           Mon 18 Oct 2021 10:34:27 AM CDT
Linux version 5.14.13 (nixbld@localhost) (gcc (GCC) 10.3.0, GNU ld (GNU Binutils) 2.35.2) #1-NixOS SMP Sun Oct 17 08:44:51 UTC 2021
 ~                                              Mon 18 Oct 2021 10:34:28 AM CDT
```

Booted with binutils 2.35.2 without the CVE patch; trying to switch home-manager now. Looks like this could go smoothly. (At least for NixOS with GNOME)
