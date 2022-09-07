From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zef: 0.13.8 -> 0.14.2
Date: Wed, 07 Sep 2022 19:05:15 +0000
Message-ID: <190088.c1239769947@nixpkgs.nixlore.dev>
In-Reply-To: <190088@nixpkgs.nixlore.dev>
References: <190088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190088#issuecomment-1239769947
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there a runtime dependency missing?
```
[nix-shell:~/.cache/nixpkgs-review/pr-190088]$ ./results/zef/bin/zef-j
/usr/bin/env: ‘rakudo-j’: No such file or directory
```
