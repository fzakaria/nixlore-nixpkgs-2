From: "fzakaria" <fzakaria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doh-proxy-rust: init at 0.3.8
Date: Mon, 17 Aug 2020 21:28:23 +0000
Message-ID: <91318.rc471785147@nixpkgs.nixlore.dev>
In-Reply-To: <91318.patch.720f19156e30@nixpkgs.nixlore.dev>
References: <91318@nixpkgs.nixlore.dev> <91318.patch.720f19156e30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91318#discussion_r471785147
X-GitHub-Login: fzakaria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -7598,6 +7598,12 @@
> [...]
>      name = "Steve Elliott";
>    };
> +  stephank = {
> +    email = "nix@stephank.nl";
> +    github = "stephank";
> +    githubId = 89950;
> +    name = "Stéphan Kochen";
> +  };

I've seen reviewers preferring this to be a separate commit.
(the commit tag line has a format when adding new maintainers)
