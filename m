From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] hyperpotamus: init at 0.38.2
Date: Sat, 10 Apr 2021 14:41:49 +0000
Message-ID: <118992.rc611053048@nixpkgs.nixlore.dev>
In-Reply-To: <118992.patch.b79b14ac0492@nixpkgs.nixlore.dev>
References: <118992@nixpkgs.nixlore.dev> <118992.patch.b79b14ac0492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118992#discussion_r611053048
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/hyperpotamus/node-packages.nix b/pkgs/tools/networking/hyperpotamus/node-packages.nix
> @@ -0,0 +1,1889 @@
> [...]
> +      homepage = https://github.com/pmarkert/hyperpotamus/wiki;
> +      license = "MIT";
> +    };
> +    production = true;
> +    bypassCache = true;
> +    reconstructLock = true;
> +  };
> +}

Missing final newline.
