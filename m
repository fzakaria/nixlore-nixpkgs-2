From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] javacc: 7.0.10 -> 7.0.12
Date: Mon, 22 Aug 2022 06:53:15 +0000
Message-ID: <183392.c1221926931@nixpkgs.nixlore.dev>
In-Reply-To: <183392@nixpkgs.nixlore.dev>
References: <183392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183392#issuecomment-1221926931
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@limeytexan Is this behavior intended?
```
[nix-shell:~/.cache/nixpkgs-review/pr-183392]$ ./results/javacc/bin/javacc 
./results/javacc/bin/javacc: line 8: java: command not found
```
