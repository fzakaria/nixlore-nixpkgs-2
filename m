From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exploitdb: 2022-09-22 -> 2022-09-24
Date: Sun, 25 Sep 2022 17:37:45 +0000
Message-ID: <192911.c1257241795@nixpkgs.nixlore.dev>
In-Reply-To: <192911@nixpkgs.nixlore.dev>
References: <192911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192911#issuecomment-1257241795
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[nix-shell:~/.cache/nixpkgs-review/pr-192911]$ ./results/exploitdb/bin/searchsploit Teleport v10.1.1
[i] Found (#1): /nix/store/iprcxds75x0a6d3xd4846vqkglgz1x52-exploitdb-2022-09-24/share/exploitdb/files_exploits.csv
[i] To remove this message, please edit "/nix/store/iprcxds75x0a6d3xd4846vqkglgz1x52-exploitdb-2022-09-24/share/exploitdb/.searchsploit_rc" for "files_exploits.csv" (package_array: exploitdb)

[i] Found (#1): /nix/store/iprcxds75x0a6d3xd4846vqkglgz1x52-exploitdb-2022-09-24/share/exploitdb/files_shellcodes.csv
[i] To remove this message, please edit "/nix/store/iprcxds75x0a6d3xd4846vqkglgz1x52-exploitdb-2022-09-24/share/exploitdb/.searchsploit_rc" for "files_shellcodes.csv" (package_array: exploitdb)

------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- ---------------------------------
 Exploit Title                                                                                                                                                                                                                                                                                                                                               |  Path
------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- ---------------------------------
Teleport v10.1.1 - Remote Code Execution (RCE)                                                                                                                                                                                                                                                                                                               | multiple/remote/51019.txt
------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- ---------------------------------
Shellcodes: No Results
```
