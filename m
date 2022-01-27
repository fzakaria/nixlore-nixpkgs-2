From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exploitdb: 2022-01-25 -> 2022-01-26
Date: Thu, 27 Jan 2022 15:30:16 +0000
Message-ID: <157016.c1023336329@nixpkgs.nixlore.dev>
In-Reply-To: <157016@nixpkgs.nixlore.dev>
References: <157016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157016#issuecomment-1023336329
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[nix-shell:~/.cache/nixpkgs-review/pr-157016]$ ./results/exploitdb/bin/searchsploit Online Project Time Management System 1.0
[i] Found (#1): /nix/store/693ilfll0rcyvd4q7lqckhilzm1ibj6a-exploitdb-2022-01-26/share/exploitdb/files_exploits.csv
[i] To remove this message, please edit "/nix/store/693ilfll0rcyvd4q7lqckhilzm1ibj6a-exploitdb-2022-01-26/share/exploitdb/.searchsploit_rc" for "files_exploits.csv" (package_array: exploitdb)

[i] Found (#1): /nix/store/693ilfll0rcyvd4q7lqckhilzm1ibj6a-exploitdb-2022-01-26/share/exploitdb/files_shellcodes.csv
[i] To remove this message, please edit "/nix/store/693ilfll0rcyvd4q7lqckhilzm1ibj6a-exploitdb-2022-01-26/share/exploitdb/.searchsploit_rc" for "files_shellcodes.csv" (package_array: exploitdb)

------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- ---------------------------------
 Exploit Title                                                                                                                                                                                                                                                     |  Path
------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- ---------------------------------
Online Project Time Management System 1.0 - Multiple Stored Cross Site Scripting (XSS) (Authenticated)                                                                                                                                                             | php/webapps/50683.txt
Online Project Time Management System 1.0 - SQLi (Authenticated)                                                                                                                                                                                                   | php/webapps/50682.txt
------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- ---------------------------------
Shellcodes: No Results
```
