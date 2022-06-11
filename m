From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exploitdb: 2022-06-04 -> 2022-06-11
Date: Sat, 11 Jun 2022 09:19:35 +0000
Message-ID: <177265.c1152887798@nixpkgs.nixlore.dev>
In-Reply-To: <177265@nixpkgs.nixlore.dev>
References: <177265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177265#issuecomment-1152887798
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[nix-shell:~/.cache/nixpkgs-review/pr-177265]$ ./results/exploitdb/bin/searchsploit WordPress Plugin Motopress Hotel
[i] Found (#1): /nix/store/dgb8hpfryv0a0v2m91g93j9k371hwh30-exploitdb-2022-06-11/share/exploitdb/files_exploits.csv
[i] To remove this message, please edit "/nix/store/dgb8hpfryv0a0v2m91g93j9k371hwh30-exploitdb-2022-06-11/share/exploitdb/.searchsploit_rc" for "files_exploits.csv" (package_array: exploitdb)

[i] Found (#1): /nix/store/dgb8hpfryv0a0v2m91g93j9k371hwh30-exploitdb-2022-06-11/share/exploitdb/files_shellcodes.csv
[i] To remove this message, please edit "/nix/store/dgb8hpfryv0a0v2m91g93j9k371hwh30-exploitdb-2022-06-11/share/exploitdb/.searchsploit_rc" for "files_shellcodes.csv" (package_array: exploitdb)

------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ ---------------------------------
 Exploit Title                                                                                                                                                                                                                                  |  Path
------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ ---------------------------------
WordPress Plugin Motopress Hotel Booking Lite 4.2.4 - SQL Injection                                                                                                                                                                             | php/webapps/50869.txt
WordPress Plugin Motopress Hotel Booking Lite 4.2.4 - Stored Cross-Site Scripting (XSS)                                                                                                                                                         | php/webapps/50951.txt
------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ ---------------------------------
Shellcodes: No Results
```
