From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Haskell updates maintainer
Date: Thu, 06 Nov 2025 09:56:06 +0000
Message-ID: <227427.rc2498289952@nixpkgs.nixlore.dev>
In-Reply-To: <227427.patch.45ec842b0bdd@nixpkgs.nixlore.dev>
References: <227427@nixpkgs.nixlore.dev> <227427.patch.45ec842b0bdd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227427#discussion_r2498289952
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -15410,6 +15410,12 @@
> [...]
>      name = "Thibaut Marty";
>    };
> +  thielema = {
> +    name = "Henning Thielemann";
> +    email = "nix@henning-thielemann.de";
> +    github = "thielema";
> +    githubId = 898989;
> +  };

@thielema it looks like you are not part of the @NixOS/nixpkgs-maintainers team, you likely missed the invite when you became maintainer / the team was created. This means you can't be requested for review properly. Please consider requesting another invite, see https://github.com/NixOS/nixpkgs/tree/master/maintainers#tools-for-maintainers for how to do that.
