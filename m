From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exploitdb: 2021-08-24 -> 2021-08-28
Date: Sat, 28 Aug 2021 10:19:45 +0000
Message-ID: <136023.r741012409@nixpkgs.nixlore.dev>
In-Reply-To: <136023@nixpkgs.nixlore.dev>
References: <136023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136023#pullrequestreview-741012409
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

Tested on x86_64-linux
```
[[...] nixpkgs]$ ./results/bin/searchsploit CyberPanel 2.1
[...]

------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- ---------------------------------
 Exploit Title                                                                                                                                                                                                                                                     |  Path
------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- ---------------------------------
CyberPanel 2.1 - Remote Code Execution (RCE) (Authenticated)                                                                                                                                                                                                       | multiple/webapps/50230.py
------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- ---------------------------------
Shellcodes: No Results
```

Reviewed-by: applePrincess <applePrincess@users.noreply.github.com>
