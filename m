From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doc: Mention how to contribute to it
Date: Thu, 22 Oct 2020 12:45:11 +0000
Message-ID: <101364.rc510130256@nixpkgs.nixlore.dev>
In-Reply-To: <101364.patch.7fb1e3af7722@nixpkgs.nixlore.dev>
References: <101364@nixpkgs.nixlore.dev> <101364.patch.7fb1e3af7722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101364#discussion_r510130256
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/README b/nixos/doc/manual/README
> @@ -1,12 +0,0 @@
> [...]
> -
> -When you have Nix on your system, in the root directory of the project
> -(i.e., `nixpkgs`), run:
> -
> -    nix-build nixos/release.nix -A manual.x86_64-linux
> -
> -When this command successfully finishes, it will tell you where the
> -manual got generated.

I liked having the documentation right there, especially given it's not just a straightforward 'make'. Perhaps at least leave a link to the manual?
