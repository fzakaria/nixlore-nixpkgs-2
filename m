From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pocketbase: 0.6.0 -> 0.7.2
Date: Sun, 11 Sep 2022 09:06:59 +0000
Message-ID: <190630.c1242922191@nixpkgs.nixlore.dev>
In-Reply-To: <190630@nixpkgs.nixlore.dev>
References: <190630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190630#issuecomment-1242922191
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure how to test it properly
```
[nix-shell:~/.cache/nixpkgs-review/pr-190630]$ CWD=/tmp ./results/pocketbase/bin/pocketbase
2022/09/11 11:05:56 mkdir results/pocketbase/bin/pb_data: read-only file system
```
