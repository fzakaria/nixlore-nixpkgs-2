From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exploitdb: 2022-07-12 -> 2022-07-22
Date: Fri, 22 Jul 2022 10:01:35 +0000
Message-ID: <182448.c1192403270@nixpkgs.nixlore.dev>
In-Reply-To: <182448@nixpkgs.nixlore.dev>
References: <182448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182448#issuecomment-1192403270
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[nix-shell:~/.cache/nixpkgs-review/pr-182448]$ ./results/exploitdb/bin/searchsploit Kite 1.2021.610.0
[i] Found (#1): /nix/store/la5bd0v14acs2asjmsbf9b7q6xb4hvm9-exploitdb-2022-07-22/share/exploitdb/files_exploits.csv
[i] To remove this message, please edit "/nix/store/la5bd0v14acs2asjmsbf9b7q6xb4hvm9-exploitdb-2022-07-22/share/exploitdb/.searchsploit_rc" for "files_exploits.csv" (package_array: exploitdb)

[i] Found (#1): /nix/store/la5bd0v14acs2asjmsbf9b7q6xb4hvm9-exploitdb-2022-07-22/share/exploitdb/files_shellcodes.csv
[i] To remove this message, please edit "/nix/store/la5bd0v14acs2asjmsbf9b7q6xb4hvm9-exploitdb-2022-07-22/share/exploitdb/.searchsploit_rc" for "files_shellcodes.csv" (package_array: exploitdb)

--------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- ---------------------------------
 Exploit Title                                                                                                                                                                                                                                                                               |  Path
--------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- ---------------------------------
Kite 1.2021.610.0 - Unquoted Service Path                                                                                                                                                                                                                                                    | windows/local/50975.txt
--------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- ---------------------------------
Shellcodes: No Results
```
