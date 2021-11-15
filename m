From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/agate: init
Date: Mon, 15 Nov 2021 17:56:01 +0000
Message-ID: <141650.rc749558726@nixpkgs.nixlore.dev>
In-Reply-To: <141650.patch.354b24078289@nixpkgs.nixlore.dev>
References: <141650@nixpkgs.nixlore.dev> <141650.patch.354b24078289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141650#discussion_r749558726
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/gemini/agate/default.nix b/pkgs/servers/gemini/agate/default.nix
> @@ -1,17 +1,17 @@
> [...]
>      repo = pname;
>      rev = "v${version}";
> -    sha256 = "sha256-miIMz4Lk4R5So96Ceqe1Fl5ozpf47qWq0GgtKFDDCCA=";
> +    sha256 = "sha256-gI03MJgqU+nTBJBNoj1kI/UOfXVQUcwZsRS9bK8ffU4=";
>    };
>  
> -  cargoSha256 = "sha256-NZpqCl37dZUvXmn4Q1Pvbz3LSxk1s0s5x1CBO0POA/4=";
> +  cargoSha256 = "sha256-hPGzTUe9WWUIZd7yuLNtD2wirB8EuhAeoXV7jWZzuQI=";

```suggestion
  cargoSha256 = "sha256-Qq35VfvVc2XebYnpU6uyXEp9R3VOeeEeF1PHusIrJyM=";
```
