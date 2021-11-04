From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exploitdb: 2021-11-02 -> 2021-11-04
Date: Thu, 04 Nov 2021 13:17:06 +0000
Message-ID: <144614.c960904979@nixpkgs.nixlore.dev>
In-Reply-To: <144614@nixpkgs.nixlore.dev>
References: <144614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144614#issuecomment-960904979
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[nix-shell:~/.cache/nixpkgs-review/pr-144614]$ ./results/exploitdb/bin/searchsploit RDP Manager 4.9.9.3
[i] Found (#1): /nix/store/6f0azjl2h40ql7gq65x6ycnv69fwg0gl-exploitdb-2021-11-04/share/exploitdb/files_exploits.csv
[i] To remove this message, please edit "/nix/store/6f0azjl2h40ql7gq65x6ycnv69fwg0gl-exploitdb-2021-11-04/share/exploitdb/.searchsploit_rc" for "files_exploits.csv" (package_array: exploitdb)

[i] Found (#1): /nix/store/6f0azjl2h40ql7gq65x6ycnv69fwg0gl-exploitdb-2021-11-04/share/exploitdb/files_shellcodes.csv
[i] To remove this message, please edit "/nix/store/6f0azjl2h40ql7gq65x6ycnv69fwg0gl-exploitdb-2021-11-04/share/exploitdb/.searchsploit_rc" for "files_shellcodes.csv" (package_array: exploitdb)

---------------------------------------------------------------------------------------------------------------------------------------------------------------------- ---------------------------------
 Exploit Title                                                                                                                                                        |  Path
---------------------------------------------------------------------------------------------------------------------------------------------------------------------- ---------------------------------
RDP Manager 4.9.9.3 - Denial-of-Service (PoC)                                                                                                                         | windows/local/50484.txt
---------------------------------------------------------------------------------------------------------------------------------------------------------------------- ---------------------------------
Shellcodes: No Results
```
