From: "zeta-00" <zeta-00@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: help packaging the `Eclipse JDT Language Server` with nix, and placing it in nixpkgs:
Date: Sat, 19 Dec 2020 23:26:55 +0000
Message-ID: <97814.c748539092@nixpkgs.nixlore.dev>
In-Reply-To: <97814@nixpkgs.nixlore.dev>
References: <97814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97814#issuecomment-748539092
X-GitHub-Login: zeta-00
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matt-snider , hello again, ok, I tried to place the nix code from your commit code into a file named java-lsp.nix and import it into shell.nix, to install java-lsp in an isolated environment, but the terminal returned a nix type error, pasted below is my issue posted in reddit:

https://www.reddit.com/r/NixOS/comments/kghs1w/can_someone_help_me_with_this_terminal_nix_error/
