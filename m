From: "Zahrun" <Zahrun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker: add pointer to related nix option
Date: Tue, 21 Mar 2023 20:55:42 +0000
Message-ID: <222405.c1478567484@nixpkgs.nixlore.dev>
In-Reply-To: <222405@nixpkgs.nixlore.dev>
References: <222405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222405#issuecomment-1478567484
X-GitHub-Login: Zahrun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please see https://github.com/NixOS/nixpkgs/issues/221698 and https://github.com/NixOS/nixpkgs/issues/196280.
I had the idea when I saw [solaar indicating appropriate option in longDescription](https://search.nixos.org/packages?channel=22.11&show=solaar&from=0&size=50&sort=relevance&type=packages&query=solaar).

Actually, I think that it would be even better to add a meta flag relatedOptions that we can fill per package, give all the options that relate to each package and that will pop out visibly in https://search.nixos.org/packages. What do you think?

Maybe it's time to open a separate issue to discuss this.
