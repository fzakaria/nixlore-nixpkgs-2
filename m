From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exploitdb: 2022-06-11 -> 2022-06-15
Date: Wed, 15 Jun 2022 14:12:33 +0000
Message-ID: <177763.c1156527510@nixpkgs.nixlore.dev>
In-Reply-To: <177763@nixpkgs.nixlore.dev>
References: <177763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177763#issuecomment-1156527510
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[nix-shell:~/.cache/nixpkgs-review/pr-177763]$ ./results/exploitdb/bin/searchsploit Real Player v.20.0.8.310 G2 Control
[i] Found (#1): /nix/store/yml95f3r1rvk232730xddslly84jsmhm-exploitdb-2022-06-15/share/exploitdb/files_exploits.csv
[i] To remove this message, please edit "/nix/store/yml95f3r1rvk232730xddslly84jsmhm-exploitdb-2022-06-15/share/exploitdb/.searchsploit_rc" for "files_exploits.csv" (package_array: exploitdb)

[i] Found (#1): /nix/store/yml95f3r1rvk232730xddslly84jsmhm-exploitdb-2022-06-15/share/exploitdb/files_shellcodes.csv
[i] To remove this message, please edit "/nix/store/yml95f3r1rvk232730xddslly84jsmhm-exploitdb-2022-06-15/share/exploitdb/.searchsploit_rc" for "files_shellcodes.csv" (package_array: exploitdb)

------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ ---------------------------------
 Exploit Title                                                                                                                                                                                                                                  |  Path
------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ ---------------------------------
Real Player v.20.0.8.310 G2 Control - 'DoGoToURL()' Remote Code Execution (RCE)                                                                                                                                                                 | windows/local/50953.txt
------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ ---------------------------------
Shellcodes: No Results
```
