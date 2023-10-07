From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stressapptest: 1.0.9 -> 1.0.11
Date: Sat, 07 Oct 2023 07:19:29 +0000
Message-ID: <259527.r1663013933@nixpkgs.nixlore.dev>
In-Reply-To: <259527@nixpkgs.nixlore.dev>
References: <259527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259527#pullrequestreview-1663013933
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
❯ stressapptest
2023/10/07-09:18:25(CEST) Log: Commandline - stressapptest
2023/10/07-09:18:25(CEST) Stats: SAT revision 1.0.11_autoconf, 64 bit binary
2023/10/07-09:18:25(CEST) Log: reproducible @ reproducible on Tue Jan  1 00:00:00 UTC 1980 from open source release
2023/10/07-09:18:25(CEST) Log: 1 nodes, 12 cpus.
2023/10/07-09:18:25(CEST) Log: Defaulting to 12 copy threads
2023/10/07-09:18:25(CEST) Log: Total 32047 MB. Free 5755 MB. Hugepages 0 MB. Targeting 30253 MB (94%)
2023/10/07-09:18:25(CEST) Log: Prefer plain malloc memory allocation.
2023/10/07-09:18:25(CEST) Log: Using mmap() allocation at 0x7fa30f719000.
2023/10/07-09:18:25(CEST) Stats: Starting SAT, 30253M, 20 seconds
```
can confirm stressed my system
