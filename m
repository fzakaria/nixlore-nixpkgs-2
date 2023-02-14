From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uwufetch: 2.0 -> 2.1
Date: Tue, 14 Feb 2023 14:33:32 +0000
Message-ID: <216239.c1429842613@nixpkgs.nixlore.dev>
In-Reply-To: <216239@nixpkgs.nixlore.dev>
References: <216239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216239#issuecomment-1429842613
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

crashes for me
```
[nix-shell:~/.cache/nixpkgs-review/pr-216239]$ ./results/uwufetch/bin/uwufetch                                                                                                                                                                                                                                                                                             
*** buffer overflow detected ***: terminated
Aborted (core dumped)
```
