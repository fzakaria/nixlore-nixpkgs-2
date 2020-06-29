From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bully: 1.1 -> 1.4-00
Date: Mon, 29 Jun 2020 00:56:39 +0000
Message-ID: <91386.c650849459@nixpkgs.nixlore.dev>
In-Reply-To: <91386@nixpkgs.nixlore.dev>
References: <91386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91386#issuecomment-650849459
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It already is:

$ nix repl
Welcome to Nix version 2.3.6. Type :? for help.

nix-repl> :l <nixpkgs>
Added 12019 variables.

nix-repl> openssl.version
"1.1.1g"
