From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Doc: Converted Bower docs from xml to md
Date: Sun, 06 Dec 2020 06:17:54 +0000
Message-ID: <105021.rc536967334@nixpkgs.nixlore.dev>
In-Reply-To: <105021.rc536939882@nixpkgs.nixlore.dev>
References: <105021@nixpkgs.nixlore.dev> <105021.rc536939882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105021#discussion_r536967334
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/bower.section.md b/doc/languages-frameworks/bower.section.md
> @@ -0,0 +1,155 @@
> [...]
> +
> +Bower can be run interactively, by installing `nodePackages.bower`. More interestingly, the Bower components can be declared in a Nix derivation, with the help of `nodePackages.bower2nix`.
> +
> +## bower2nix usage {#ssec-bower2nix-usage}
> +Suppose you have a `bower.json` with the following contents:
> +
> +### Example bower.json {#ex-bowerJson}
> +```nix

This does not seem to have been resolved.
