From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Netfilter packages/updates
Date: Fri, 15 Oct 2021 15:18:08 +0000
Message-ID: <140994.rc729913485@nixpkgs.nixlore.dev>
In-Reply-To: <140994.patch.4b6e1440e64a@nixpkgs.nixlore.dev>
References: <140994@nixpkgs.nixlore.dev> <140994.patch.4b6e1440e64a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140994#discussion_r729913485
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -11000,6 +11000,12 @@
> [...]
>      name = "Tom McLaughlin";
>    };
> +  thomassdk = {
> +    email = "thomassdk@pm.me";
> +    github = "thomassdk";
> +    githubId = 32598350;
> +    name = "Thomas Kelly";
> +  };

Please put this in a separate commit with commit message `maintainers: add thomassdk`
