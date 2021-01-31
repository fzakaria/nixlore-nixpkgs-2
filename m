From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Second attempt at adding PeerTube package
Date: Sun, 31 Jan 2021 08:39:51 +0000
Message-ID: <106492.rc567389421@nixpkgs.nixlore.dev>
In-Reply-To: <106492.patch.616453e6df26@nixpkgs.nixlore.dev>
References: <106492@nixpkgs.nixlore.dev> <106492.patch.616453e6df26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106492#discussion_r567389421
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -8767,6 +8767,12 @@
> [...]
>      name = "Stefan Junker";
>    };
> +  stevenroose = {
> +    email = "github@stevenroose.org";
> +    github = "stevenroose";
> +    githubId = 853468;
> +    name = "Steven Roose";
> +  };

Can you split this into a seperate commit?
