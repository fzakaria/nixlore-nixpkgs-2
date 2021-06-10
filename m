From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redfang: init at 2.5
Date: Thu, 10 Jun 2021 06:39:41 +0000
Message-ID: <126371.r680392586@nixpkgs.nixlore.dev>
In-Reply-To: <126371@nixpkgs.nixlore.dev>
References: <126371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126371#pullrequestreview-680392586
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/126371#issuecomment-858352234)
- [ ] all depending packages build
- [x] tested on x86_64
```bash
...ew/pr-126371]$ sudo ./results/redfang/bin/fang 
redfang - the bluetooth hunter ver 2.5
(c)2003 @stake Inc
author:   Ollie Whitehouse <ollie@atstake.com>
enhanced: threads by Simon Halsall <s.halsall@eris.qinetiq.com>
enhanced: device info discovery by Stephen Kapp <skapp@atstake.com>
Scanning 281474976710656 address(es)
Address range 00:00:00:00:00:00 -> ff:ff:ff:ff:ff:ff
^Cne 2 - 00:00:00:00:00:02 
```
