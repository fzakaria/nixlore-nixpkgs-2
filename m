From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gvls: init at 0.14.3
Date: Tue, 22 Jun 2021 01:50:48 +0000
Message-ID: <127703.rc655817722@nixpkgs.nixlore.dev>
In-Reply-To: <127703.rc655785214@nixpkgs.nixlore.dev>
References: <127703@nixpkgs.nixlore.dev> <127703.rc655785214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127703#discussion_r655817722
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/gvls/default.nix b/pkgs/development/tools/gvls/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +    glib
> +    gtk3
> +    gtksourceview3
> +    json-glib
> +    jsonrpc-glib
> +    libgee
> +    vala
> +  ];

Not sure, as I'm inheriting the codebase from worldofpeace. I've only built it and tested the binary. I'll look into it more and come to a conclusion.
