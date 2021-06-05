From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kubebuilder: init at 3.0.1
Date: Sat, 05 Jun 2021 23:20:59 +0000
Message-ID: <125242.rc646047622@nixpkgs.nixlore.dev>
In-Reply-To: <125242.patch.d856ea701b26@nixpkgs.nixlore.dev>
References: <125242@nixpkgs.nixlore.dev> <125242.patch.d856ea701b26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125242#discussion_r646047622
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -1891,6 +1891,16 @@
>      githubId = 3392199;
>      name = "Calum MacRae";
>    };
> +  cmars = {

Please put this into a separate commit with the message ``maintainers: add NAME`` and sort it alphabetically.
