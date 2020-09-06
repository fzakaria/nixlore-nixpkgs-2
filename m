From: "bkchr" <bkchr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/59] Qt 5.15.0
Date: Sun, 06 Sep 2020 19:15:18 +0000
Message-ID: <97242.c687874613@nixpkgs.nixlore.dev>
In-Reply-To: <97242@nixpkgs.nixlore.dev>
References: <97242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97242#issuecomment-687874613
X-GitHub-Login: bkchr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ttuegel can you build the current state?

I tried merging your pr into master and get the following error:
```
error: attribute 'qtbase' missing, at /home/bastian/projects/nixos/nixos-config/nixpkgs/pkgs/desktops/plasma-5/default.nix:85:43
```
