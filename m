From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dotenv-linter: init at 3.0.0
Date: Tue, 02 Feb 2021 22:44:26 +0000
Message-ID: <111685.rc568983094@nixpkgs.nixlore.dev>
In-Reply-To: <111685.patch.61947bee3fde@nixpkgs.nixlore.dev>
References: <111685@nixpkgs.nixlore.dev> <111685.patch.61947bee3fde@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111685#discussion_r568983094
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/dotenv-linter/default.nix b/pkgs/development/tools/analysis/dotenv-linter/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    sha256 = "sha256-3Lj5GtWGyWDkZPhxYQu7UWzmh7TO5wk1UJ0lek1jTto=";
> +  };
> +
> +  cargoSha256 = "sha256-zdvIC+VUASjhrlyRts+JJeh5xdcdpX6Ixle6HhbMJJU=";
> +
> +  meta = with lib; {
> +    description = "";
> +    homepage = "";

Please add this information.
