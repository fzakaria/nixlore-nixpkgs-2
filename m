From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gog-downloader: init at 1.2.3
Date: Sat, 29 Jul 2023 11:05:56 +0000
Message-ID: <245971.c1656706025@nixpkgs.nixlore.dev>
In-Reply-To: <245971@nixpkgs.nixlore.dev>
References: <245971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245971#issuecomment-1656706025
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm really new myself, so I don't really have the experience to provide any useful guidance. I see you have a CI workflow, basically just gotta Nix-ify that. I see there's a [PHP section in the nixpkgs manual](https://nixos.org/manual/nixpkgs/stable/#sec-php). Do you know of any other PHP apps that are in nixpkgs? I looked at the [php section](https://github.com/NixOS/nixpkgs/tree/master/pkgs/development/php-packages) and see a lot of them do the same you're already doing with fetchUrl, so maybe you're good to go already. Hoping someone with more experience chimes in.
