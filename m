From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exploitdb: 2022-02-09 -> 2022-02-11
Date: Fri, 11 Feb 2022 15:50:37 +0000
Message-ID: <159273.c1036353441@nixpkgs.nixlore.dev>
In-Reply-To: <159273@nixpkgs.nixlore.dev>
References: <159273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159273#issuecomment-1036353441
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[nix-shell:~/.cache/nixpkgs-review/pr-159273]$ ./results/exploitdb/bin/searchsploit Cain\ \&\ Abel 4.9.56
[i] Found (#1): /nix/store/2bs5n6kp9k3h554hxiyw9zv9h3n1jk1y-exploitdb-2022-02-11/share/exploitdb/files_exploits.csv
[i] To remove this message, please edit "/nix/store/2bs5n6kp9k3h554hxiyw9zv9h3n1jk1y-exploitdb-2022-02-11/share/exploitdb/.searchsploit_rc" for "files_exploits.csv" (package_array: exploitdb)

[i] Found (#1): /nix/store/2bs5n6kp9k3h554hxiyw9zv9h3n1jk1y-exploitdb-2022-02-11/share/exploitdb/files_shellcodes.csv
[i] To remove this message, please edit "/nix/store/2bs5n6kp9k3h554hxiyw9zv9h3n1jk1y-exploitdb-2022-02-11/share/exploitdb/.searchsploit_rc" for "files_shellcodes.csv" (package_array: exploitdb)

------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ ---------------------------------
 Exploit Title                                                                                                                                                                                              |  Path
------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ ---------------------------------
Cain & Abel 4.9.56 - Unquoted Service Path                                                                                                                                                                  | windows/local/50728.txt
------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ ---------------------------------
Shellcodes: No Results
```
