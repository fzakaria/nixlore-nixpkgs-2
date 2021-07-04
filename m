From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exploitdb: 2021-07-02 -> 2021-07-03
Date: Sun, 04 Jul 2021 16:33:18 +0000
Message-ID: <129251.r698691087@nixpkgs.nixlore.dev>
In-Reply-To: <129251@nixpkgs.nixlore.dev>
References: <129251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129251#pullrequestreview-698691087
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested on x86_64-linux

```
[ [...] nixpkgs]$ ./result/bin/searchsploit -e Scratch Desktop
[...]
------------------------------------------------------------------------------------------------------------------------------------------- ---------------------------------
 Exploit Title                                                                                                                             |  Path
------------------------------------------------------------------------------------------------------------------------------------------- ---------------------------------
Scratch Desktop 3.17 - Cross-Site Scripting/Remote Code Execution (XSS/RCE)                                                                | multiple/webapps/50079.txt
------------------------------------------------------------------------------------------------------------------------------------------- ---------------------------------
Shellcodes: No Results
```

Reviewed-by: applePrincess <applePrincess@users.noreply.github.com>
