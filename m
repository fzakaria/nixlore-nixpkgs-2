From: "fr34k8" <fr34k8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Support for Apple Silicon (aarch64-darwin)
Date: Tue, 17 Aug 2021 13:32:04 +0000
Message-ID: <95903.c900301820@nixpkgs.nixlore.dev>
In-Reply-To: <95903@nixpkgs.nixlore.dev>
References: <95903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95903#issuecomment-900301820
X-GitHub-Login: fr34k8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've opened #129427 to make sure evaluation errors don't slip into master.
>
> The last bit missing is documentation and user testing.
>
> I'd encourage M1 users to install Nix via:
>
> ```
> $ sh <(curl -L https://nixos.org/nix/install) --darwin-use-unencrypted-nix-store-volume --daemon
> ```
Installation works flawlessly! Thanks ! any plans on updating the documentation also ?
