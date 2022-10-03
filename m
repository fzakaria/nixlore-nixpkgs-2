From: "soupglasses" <soupglasses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Generic Colourizer
Date: Mon, 03 Oct 2022 09:59:17 +0000
Message-ID: <194131.c1265208765@nixpkgs.nixlore.dev>
In-Reply-To: <194131@nixpkgs.nixlore.dev>
References: <194131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/194131#issuecomment-1265208765
X-GitHub-Login: soupglasses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You may need to source it in your bashrc/zshrc. With nix profiles it would be for example `source ~/.nix-profile/etc/grc.zsh`. You can also use `which grc` and look for where the `../etc/grc.zsh` would be on your system.
