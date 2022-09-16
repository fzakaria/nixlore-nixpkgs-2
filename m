From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tracebox: 0.2 -> 0.4.4
Date: Fri, 16 Sep 2022 11:56:05 +0000
Message-ID: <191388.c1249273943@nixpkgs.nixlore.dev>
In-Reply-To: <191388@nixpkgs.nixlore.dev>
References: <191388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191388#issuecomment-1249273943
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It fails to print version correctly, would be good to fix this
```
[nix-shell:~/.cache/nixpkgs-review/pr-191388]$ ./results/tracebox/bin/tracebox -V

```
