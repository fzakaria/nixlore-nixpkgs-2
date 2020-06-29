From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell-language-server: init at 0.1.0.0
Date: Mon, 29 Jun 2020 13:24:38 +0000
Message-ID: <91279.c651118485@nixpkgs.nixlore.dev>
In-Reply-To: <91279@nixpkgs.nixlore.dev>
References: <91279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91279#issuecomment-651118485
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GuillaumeDesforges Thank you for putting so much work into this! 

I have compiled and tested this on a project of mine with neovim+coc.nvim. Works like a charm.

We should probably do something like https://github.com/NixOS/nixpkgs/pull/89450 for haskell-language-server, too.

I have also tried running the `./update.sh` script. It reproduced exactly the same to nix expressions. Seems to work.
