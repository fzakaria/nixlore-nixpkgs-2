From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sftpgo: init at 2.4.0
Date: Fri, 18 Nov 2022 09:40:43 +0000
Message-ID: <197368.rc1026219014@nixpkgs.nixlore.dev>
In-Reply-To: <197368.patch.d34d237a728d@nixpkgs.nixlore.dev>
References: <197368@nixpkgs.nixlore.dev> <197368.patch.d34d237a728d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197368#discussion_r1026219014
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -13538,6 +13538,12 @@
> [...]
>      name = "Jan Beinke";
>    };
> +  thenonameguy = {
> +    email = "thenonameguy24@gmail.com";
> +    name = "Krisztian Szabo";
> +    github = "thenonameguy";
> +    githubId = 2217181;
> +  };

This change needs to be in a separated commit. 
Besides that, LGTM
