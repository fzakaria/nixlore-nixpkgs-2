From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exploitdb: 2021-08-21 -> 2021-08-24
Date: Tue, 24 Aug 2021 15:43:53 +0000
Message-ID: <135562.r737395450@nixpkgs.nixlore.dev>
In-Reply-To: <135562@nixpkgs.nixlore.dev>
References: <135562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135562#pullrequestreview-737395450
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM.

Tested on x86_64-linux
```
[[...] nixpkgs]$ ./result/bin/searchsploit Online Traffic Offense Management System 1.0
[...]

------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- ---------------------------------
 Exploit Title                                                                                                                                                                                                                                                     |  Path
------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- ---------------------------------
Online Traffic Offense Management System 1.0 - 'id' SQL Injection (Authenticated)                                                                                                                                                                                  | php/webapps/50218.txt
Online Traffic Offense Management System 1.0 - Remote Code Execution (RCE) (Unauthenticated)                                                                                                                                                                       | php/webapps/50221.py
------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- ---------------------------------
Shellcodes: No Results
```

Reviewed-by: applePrincess <applePrincess@users.noreply.github.com>
