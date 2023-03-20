From: "amnnku" <amnnku@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging Request: Vuescan
Date: Mon, 20 Mar 2023 06:42:42 +0000
Message-ID: <217996.c1475702154@nixpkgs.nixlore.dev>
In-Reply-To: <217996@nixpkgs.nixlore.dev>
References: <217996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/217996#issuecomment-1475702154
X-GitHub-Login: amnnku
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```nix
> environment.systemPackages = [ vuescan ];
> ```

Thanks @kelszo I have the derivation building now, but it fails on the ${desktopItem} missing; maybe there are other edits required to make it work, still investigating......
