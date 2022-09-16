From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meld: 3.21.2 -> 3.22.0
Date: Fri, 16 Sep 2022 11:35:39 +0000
Message-ID: <190598.c1249255936@nixpkgs.nixlore.dev>
In-Reply-To: <190598@nixpkgs.nixlore.dev>
References: <190598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190598#issuecomment-1249255936
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would be cool to fix double wrapping
```
[nix-shell:~/.cache/nixpkgs-review/pr-190598-1]$ ./results/meld/bin/
meld                    .meld-wrapped           ..meld-wrapped-wrapped  
```
