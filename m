From: "nagromLobo" <nagromLobo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zsh-prezto not building on x86_64-darwin nix-pkgs unstable
Date: Sun, 07 Feb 2021 03:23:07 +0000
Message-ID: <112253.c774584417@nixpkgs.nixlore.dev>
In-Reply-To: <112253@nixpkgs.nixlore.dev>
References: <112253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112253#issuecomment-774584417
X-GitHub-Login: nagromLobo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You know what, on further poking/thinking, I think that this is an issue in home-manager, and is captured here: https://github.com/nix-community/home-manager/issues/1773, not going to close immediately because it is probably worth the bump, but I'm thinking that this isn't an issue with nixpkgs themselves.
