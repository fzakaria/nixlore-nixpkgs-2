From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exploitdb: 2021-08-14 -> 2021-08-17
Date: Tue, 17 Aug 2021 16:50:26 +0000
Message-ID: <134484.c900462012@nixpkgs.nixlore.dev>
In-Reply-To: <134484@nixpkgs.nixlore.dev>
References: <134484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134484#issuecomment-900462012
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Change looks good to me.
```
[[...] nixpkgs]$ ./result/bin/searchsploit COMMAX Smart Home Ruvie CCTV Bridge DVR Service 
[...]

------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- ---------------------------------
 Exploit Title                                                                                                                                                                                                                                                     |  Path
------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- ---------------------------------
COMMAX Smart Home Ruvie CCTV Bridge DVR Service - Config Write / DoS (Unauthenticated)                                                                                                                                                                             | hardware/webapps/50209.txt
COMMAX Smart Home Ruvie CCTV Bridge DVR Service - RTSP Credentials Disclosure                                                                                                                                                                                      | hardware/webapps/50208.txt
------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- ---------------------------------
Shellcodes: No Results

```
