From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_[Backport_release-22.11]_microcodeIntel:_202302?= =?utf-8?q?14_=E2=86=92_20230512?=
Date: Sat, 13 May 2023 00:20:50 +0000
Message-ID: <231558.c1546462263@nixpkgs.nixlore.dev>
In-Reply-To: <231558@nixpkgs.nixlore.dev>
References: <231558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231558#issuecomment-1546462263
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’m running it now on my Core i7-10710U.

```console
$ dmesg | head -n2
[    0.000000] microcode: updated early: 0xf0 -> 0xf6, date = 2022-12-26
[    0.000000] Linux version 6.3.1 (nixbld@localhost) (gcc (GCC) 12.2.0, GNU ld (GNU Binutils) 2.40) #1-NixOS SMP PREEMPT_DYNAMIC Sun Apr 30 23:32:26 UTC 2023
```
