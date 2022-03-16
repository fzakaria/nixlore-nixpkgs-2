From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exploitdb: 2022-03-11 -> 2022-03-15
Date: Wed, 16 Mar 2022 07:53:18 +0000
Message-ID: <164378.c1068833363@nixpkgs.nixlore.dev>
In-Reply-To: <164378@nixpkgs.nixlore.dev>
References: <164378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164378#issuecomment-1068833363
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[nix-shell:~/.cache/nixpkgs-review/pr-164378]$ ./results/exploitdb/bin/searchsploit Baixar GLPI Project
[i] Found (#1): /nix/store/8rimz0bi3dsa09q50n9vhw5qvnjcqfpw-exploitdb-2022-03-15/share/exploitdb/files_exploits.csv
[i] To remove this message, please edit "/nix/store/8rimz0bi3dsa09q50n9vhw5qvnjcqfpw-exploitdb-2022-03-15/share/exploitdb/.searchsploit_rc" for "files_exploits.csv" (package_array: exploitdb)

[i] Found (#1): /nix/store/8rimz0bi3dsa09q50n9vhw5qvnjcqfpw-exploitdb-2022-03-15/share/exploitdb/files_shellcodes.csv
[i] To remove this message, please edit "/nix/store/8rimz0bi3dsa09q50n9vhw5qvnjcqfpw-exploitdb-2022-03-15/share/exploitdb/.searchsploit_rc" for "files_shellcodes.csv" (package_array: exploitdb)

---------------------------------------------------------------------------------------------------------------- ---------------------------------
 Exploit Title                                                                                                  |  Path
---------------------------------------------------------------------------------------------------------------- ---------------------------------
Baixar GLPI Project 9.4.6 - SQLi                                                                                | multiple/webapps/50823.txt
---------------------------------------------------------------------------------------------------------------- ---------------------------------
Shellcodes: No Results

```

Change looks good to me.
