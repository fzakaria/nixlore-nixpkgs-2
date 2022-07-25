From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gopass: switch to go_1_18_3
Date: Mon, 25 Jul 2022 14:50:28 +0000
Message-ID: <182327.c1194151798@nixpkgs.nixlore.dev>
In-Reply-To: <182327@nixpkgs.nixlore.dev>
References: <182327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182327#issuecomment-1194151798
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If waiting for the next staging cycle isn't acceptable

I think waiting for go 1.18.5 is OK, I've just added `nixos-22.05` input to my flake configuration and got gopass working, while having all other packages from `nixos-unstable`.
