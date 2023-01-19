From: "locallycompact" <locallycompact@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ghcWithPackages environment doesn't build with integer-simple
Date: Thu, 19 Jan 2023 14:05:58 +0000
Message-ID: <153319.c1397033065@nixpkgs.nixlore.dev>
In-Reply-To: <153319@nixpkgs.nixlore.dev>
References: <153319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/153319#issuecomment-1397033065
X-GitHub-Login: locallycompact
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.homotopic.tech/horizon/horizon-core

`nix run .#procex`

I also tried it with your 9.6.1 branch and I get the same. There's a withPackages expression in shell/
