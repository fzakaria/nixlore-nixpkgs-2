From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exploitdb: 2021-06-23 -> 2021-06-24
Date: Sat, 26 Jun 2021 02:27:12 +0000
Message-ID: <128138.r693269088@nixpkgs.nixlore.dev>
In-Reply-To: <128138@nixpkgs.nixlore.dev>
References: <128138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128138#pullrequestreview-693269088
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested on x86_64-linux

```
[[...] /nixpkgs]$ ./result/bin/searchsploit Online Library Management System
[...]

----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- ---------------------------------
 Exploit Title                                                                                                                                                                                                                                                                                                                                                                                       |  Path
----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- ---------------------------------
Online Library Management System 1.0 - 'Search' SQL Injection                                                                                                                                                                                                                                                                                                                                        | php/webapps/50053.txt
Online Library Management System 1.0 - Arbitrary File Upload                                                                                                                                                                                                                                                                                                                                         | php/webapps/48928.txt
Online Library Management System 1.0 - Arbitrary File Upload Remote Code Execution (Unauthenticated)                                                                                                                                                                                                                                                                                                 | php/webapps/50054.py
----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- ---------------------------------
Shellcodes: No Results

```

Reviewed-by: applePrincess <applePrincess@users.noreply.github.com>
