From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] termbook: init at 1.4.6
Date: Thu, 27 Apr 2023 08:20:53 +0000
Message-ID: <228401.rc1178792028@nixpkgs.nixlore.dev>
In-Reply-To: <228401.rc1178444838@nixpkgs.nixlore.dev>
References: <228401@nixpkgs.nixlore.dev> <228401.rc1178444838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228401#discussion_r1178792028
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/termbook/default.nix b/pkgs/tools/text/termbook/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +    owner = "Byron";
> +    repo = "termbook";
> +    rev = "v${version}";
> +    sha256 = "Bo3DI0cMXIfP7ZVr8MAW/Tmv+4mEJBIQyLvRfVBDG8c=";
> +  };
> +
> +  cargoSha256 = "sha256-9fFvJJlDzBmbI7hes/wfjAk1Cl2H55T5n8HLnUmDw/c=";
> +

Thanks for checking!
