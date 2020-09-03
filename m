From: "trepetti" <trepetti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] octoprint.python.pkgs.octoprint-dashboard: init at 1.13.0
Date: Thu, 03 Sep 2020 22:32:05 +0000
Message-ID: <96688.rc483288165@nixpkgs.nixlore.dev>
In-Reply-To: <96688.patch.e6f4f3a388bf@nixpkgs.nixlore.dev>
References: <96688@nixpkgs.nixlore.dev> <96688.patch.e6f4f3a388bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96688#discussion_r483288165
X-GitHub-Login: trepetti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -3623,6 +3623,12 @@
> [...]
>      name = "Yurii Izorkin";
>    };
> +  j0hax = {
> +    name = "Johannes Arnold";
> +    email = "johannes.arnold@stud.uni-hannover.de";
> +    github = "j0hax";
> +    githubId = 3802620;
> +  };

This should be its own commit:

`maintainers: add j0hax`
