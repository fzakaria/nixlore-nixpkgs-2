From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atuin: 15.0.0 -> 16.0.0
Date: Tue, 08 Aug 2023 09:31:22 +0000
Message-ID: <247867.rc1286862329@nixpkgs.nixlore.dev>
In-Reply-To: <247867.patch.55ae7110134e@nixpkgs.nixlore.dev>
References: <247867@nixpkgs.nixlore.dev> <247867.patch.55ae7110134e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247867#discussion_r1286862329
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/atuin/default.nix b/pkgs/tools/misc/atuin/default.nix
> @@ -11,20 +11,20 @@
> [...]
> +    owner = "atuinsh";
>      repo = pname;
>      rev = "v${version}";
> -    hash = "sha256-BX1WpvJMcfpepsRX0U6FJBL5/+mpUyTZxm65BbbZLJA=";
> +    hash = "sha256-Kh6aaWYV+ZG7Asvw5JdGsV+nxD+xvvQab5wLIedcQcQ=";
>    };
>  
>    # TODO: unify this to one hash because updater do not support this

No one has an idea how we can resolve this TODO?
