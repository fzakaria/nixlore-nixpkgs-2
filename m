From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exploitdb: 2022-05-18 -> 2022-05-24
Date: Thu, 26 May 2022 06:50:12 +0000
Message-ID: <174647.c1138219670@nixpkgs.nixlore.dev>
In-Reply-To: <174647@nixpkgs.nixlore.dev>
References: <174647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174647#issuecomment-1138219670
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[nix-shell:~/.cache/nixpkgs-review/pr-174647-1]$ ./results/exploitdb/bin/searchsploit OpenCart v3.x Newsletter Module
[i] Found (#1): /nix/store/fysh00arqjmpyxgk9wdim0xp67ysg7lr-exploitdb-2022-05-24/share/exploitdb/files_exploits.csv
[i] To remove this message, please edit "/nix/store/fysh00arqjmpyxgk9wdim0xp67ysg7lr-exploitdb-2022-05-24/share/exploitdb/.searchsploit_rc" for "files_exploits.csv" (package_array: exploitdb)

[i] Found (#1): /nix/store/fysh00arqjmpyxgk9wdim0xp67ysg7lr-exploitdb-2022-05-24/share/exploitdb/files_shellcodes.csv
[i] To remove this message, please edit "/nix/store/fysh00arqjmpyxgk9wdim0xp67ysg7lr-exploitdb-2022-05-24/share/exploitdb/.searchsploit_rc" for "files_shellcodes.csv" (package_array: exploitdb)

------------------------------------------------------------------------------------------------------------------------------------------------------------ ---------------------------------
 Exploit Title                                                                                                                                              |  Path
------------------------------------------------------------------------------------------------------------------------------------------------------------ ---------------------------------
OpenCart v3.x Newsletter Module - Blind SQLi                                                                                                                | php/webapps/50942.txt
------------------------------------------------------------------------------------------------------------------------------------------------------------ ---------------------------------
Shellcodes: No Results

```

Looks good to me
