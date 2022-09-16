From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exploitdb: 2022-09-02 -> 2022-09-16
Date: Fri, 16 Sep 2022 16:12:24 +0000
Message-ID: <191510.c1249547454@nixpkgs.nixlore.dev>
In-Reply-To: <191510@nixpkgs.nixlore.dev>
References: <191510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191510#issuecomment-1249547454
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[nix-shell:~/.cache/nixpkgs-review/pr-191510-1]$ ./results/exploitdb/bin/searchsploit Gitea 1.16.6
[i] Found (#1): /nix/store/pyk6bpvq6j510gi6vjw9mppp7bmh1jww-exploitdb-2022-09-16/share/exploitdb/files_exploits.csv
[i] To remove this message, please edit "/nix/store/pyk6bpvq6j510gi6vjw9mppp7bmh1jww-exploitdb-2022-09-16/share/exploitdb/.searchsploit_rc" for "files_exploits.csv" (package_array: exploitdb)

[i] Found (#1): /nix/store/pyk6bpvq6j510gi6vjw9mppp7bmh1jww-exploitdb-2022-09-16/share/exploitdb/files_shellcodes.csv
[i] To remove this message, please edit "/nix/store/pyk6bpvq6j510gi6vjw9mppp7bmh1jww-exploitdb-2022-09-16/share/exploitdb/.searchsploit_rc" for "files_shellcodes.csv" (package_array: exploitdb)

----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- ---------------------------------
 Exploit Title                                                                                                                                                                     |  Path
----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- ---------------------------------
Gitea 1.16.6 - Remote Code Execution (RCE) (Metasploit)                                                                                                                            | multiple/webapps/51009.rb
----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- ---------------------------------
Shellcodes: No Results
```
