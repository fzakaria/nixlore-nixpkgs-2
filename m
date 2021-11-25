From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Conduit (Part 1)
Date: Thu, 25 Nov 2021 22:39:54 +0000
Message-ID: <144553.rc757147837@nixpkgs.nixlore.dev>
In-Reply-To: <144553.patch.cf806553ed63@nixpkgs.nixlore.dev>
References: <144553@nixpkgs.nixlore.dev> <144553.patch.cf806553ed63@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144553#discussion_r757147837
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/matrix-conduit/default.nix b/pkgs/servers/matrix-conduit/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +    description = "A Matrix homeserver written in Rust";
> +    homepage = "https://conduit.rs/";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ pstn piegames ];
> +  };
> +}
> +
> +

2 new lines to much.
