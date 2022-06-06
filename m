From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/35] nixosTest matrix (prev also modularity, option docs)
Date: Mon, 06 Jun 2022 15:17:20 +0000
Message-ID: <176557.rc890260115@nixpkgs.nixlore.dev>
In-Reply-To: <176557.patch.1b39fb2f294a@nixpkgs.nixlore.dev>
References: <176557@nixpkgs.nixlore.dev> <176557.patch.1b39fb2f294a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176557#discussion_r890260115
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/testing/matrix.nix b/nixos/lib/testing/matrix.nix
> @@ -0,0 +1,132 @@
> [...]
> +          matrix.pill.value.red = { config, ... }: {
> +            defaults.networking.domain = "wonderland.example.com";
> +          };
> +        ```
> +
> +        you test in wonderland, and I show you how deep the rabbit hole goes...
> +
> +        Remember, all I'm offering is the multiverse... Follow me...

Just :heart:
