From: "jfvillablanca" <jfvillablanca@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onagre: fix add dependencies and wrap binary
Date: Sun, 01 Oct 2023 09:02:34 +0000
Message-ID: <235072.c1742013368@nixpkgs.nixlore.dev>
In-Reply-To: <235072@nixpkgs.nixlore.dev>
References: <235072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235072#issuecomment-1742013368
X-GitHub-Login: jfvillablanca
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> IIRC the icons just won't work with this version. The current main branch of `onagre` should work, but it is sadly not released yet. You can look at a (hopefully) working build with icons here:
> 
> ```
>  nix build github:a-kenji/dotfiles/update/onagre#nixosModules.home.onagre
>  nix run github:a-kenji/dotfiles/update/onagre#nixosModules.home.onagre
> ```

Hi, I apologize for the late reply.
I checked this out and it works on my machine! Awesome. Looks good to me so far.
