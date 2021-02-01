From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Second attempt at adding PeerTube package
Date: Mon, 01 Feb 2021 06:58:47 +0000
Message-ID: <106492.rc567598652@nixpkgs.nixlore.dev>
In-Reply-To: <106492.rc567389421@nixpkgs.nixlore.dev>
References: <106492@nixpkgs.nixlore.dev> <106492.rc567389421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106492#discussion_r567598652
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

Awesome, thanks a lot.
It just feels better having this seperated from the other changes. Feels more clean! <3
