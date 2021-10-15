From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/unifi, unifi: add pennae to maintainers
Date: Fri, 15 Oct 2021 00:38:44 +0000
Message-ID: <141647.rc729441268@nixpkgs.nixlore.dev>
In-Reply-To: <141647.patch.37a84c851155@nixpkgs.nixlore.dev>
References: <141647@nixpkgs.nixlore.dev> <141647.patch.37a84c851155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141647#discussion_r729441268
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -8709,6 +8709,12 @@
> [...]
>      name = "Nicolas Martin";
>    };
> +  pennae = {
> +    name = "pennae";
> +    email = "github@quasiparticle.net";
> +    github = "pennae";
> +    githubId = 82953136;
> +  };

Please put this into a separate commit with the message `maintainers: add pennae`
