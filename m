From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] obs-studio-plugins.obs-freeze-filter: init at 0.3.3
Date: Sat, 26 Aug 2023 18:09:00 +0000
Message-ID: <251613.rc1306501646@nixpkgs.nixlore.dev>
In-Reply-To: <251613.patch.c8aef93daea3@nixpkgs.nixlore.dev>
References: <251613@nixpkgs.nixlore.dev> <251613.patch.c8aef93daea3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251613#discussion_r1306501646
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -13873,6 +13873,16 @@
> [...]
> +    github = "pschmitt";
> +    githubId = 37886;
> +    name = "Philipp Schmitt";
> +    matrix = "@pschmitt:one.ems.host";
> +    keys = [{
> +      fingerprint = "9FBF 2ABF FB37 F7F3 F502  44E5 DC43 9C47 EACB 17F9";
> +    }];
> +  };

This should be a seperate commit
