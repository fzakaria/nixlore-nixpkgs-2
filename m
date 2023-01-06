From: "Xyz00777" <Xyz00777@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Parsec
Date: Fri, 06 Jan 2023 14:46:27 +0000
Message-ID: <95160.c1373727562@nixpkgs.nixlore.dev>
In-Reply-To: <95160@nixpkgs.nixlore.dev>
References: <95160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95160#issuecomment-1373727562
X-GitHub-Login: Xyz00777
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the parsec build who is available in the nixos repo is not working. in nur the following repo is working but i think these is not how a package should look... when i start parsec (nur package) through the command line its downloading the newest parsec version (i guess) and starts that. so its working but not with specific versions.
https://github.com/nix-community/nur-combined/blob/master/repos/iagocq/pkgs/parsec/default.nix#L176
