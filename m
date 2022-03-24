From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: rename name to pname&version
Date: Thu, 24 Mar 2022 14:56:43 +0000
Message-ID: <165297.c1077720656@nixpkgs.nixlore.dev>
In-Reply-To: <165297@nixpkgs.nixlore.dev>
References: <165297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165297#issuecomment-1077720656
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh no, i get such an error again.

```
error: attribute 'xfce4icontheme' missing

       at /home/davidak/.cache/nixpkgs-review/pr-165297/build.nix:68:9:

           67|         xcircuit
           68|         xfce."xfce4icontheme"
             |         ^
           69|         xmonad-with-packages
(use '--show-trace' to show detailed location information)
```
