From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] beefi: Init at 0.1.1
Date: Thu, 14 Jan 2021 07:08:12 +0000
Message-ID: <109329.rc557084745@nixpkgs.nixlore.dev>
In-Reply-To: <109329.patch.463c111d8fc3@nixpkgs.nixlore.dev>
References: <109329@nixpkgs.nixlore.dev> <109329.patch.463c111d8fc3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109329#discussion_r557084745
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -9299,6 +9299,11 @@
>      githubId = 303489;
>      name = "Manuel Bärenz";
>    };
> +  tu-maurice = {

Please put this into a separate commit with the message ``maintainers: add tu-maurice``.
