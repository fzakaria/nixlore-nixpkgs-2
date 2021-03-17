From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sjasmplus: init at 1.18.2
Date: Wed, 17 Mar 2021 21:59:49 +0000
Message-ID: <116671.rc596412092@nixpkgs.nixlore.dev>
In-Reply-To: <116671.patch.f4f6715c72ed@nixpkgs.nixlore.dev>
References: <116671@nixpkgs.nixlore.dev> <116671.patch.f4f6715c72ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116671#discussion_r596412092
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -2725,6 +2725,12 @@
>      githubId = 1753498;
>      name = "Dejan Lukan";
>    };
> +  electrified = {

Please put this into a separate commit with the message ``maintainers: add electrified``.
