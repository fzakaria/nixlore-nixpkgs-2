From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add trunk-ng, a fork of trunk
Date: Wed, 11 Oct 2023 17:50:44 +0000
Message-ID: <258616.rc1355477548@nixpkgs.nixlore.dev>
In-Reply-To: <258616.patch.3a1d1dac62b4@nixpkgs.nixlore.dev>
References: <258616@nixpkgs.nixlore.dev> <258616.patch.3a1d1dac62b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258616#discussion_r1355477548
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -3701,6 +3701,12 @@
> [...]
>      name = "Craig Swank";
>    };
> +  ctron = {
> +    email = "ctron@dentrassi.de";
> +    github = "ctron";
> +    githubId = 202474;
> +    name = "Jens Reimann";
> +  };

Please split the maintainer addition to its own commit.
