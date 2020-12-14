From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tfsec: 0.27.0 -> 0.36.10
Date: Mon, 14 Dec 2020 23:21:16 +0000
Message-ID: <106779.rc542918322@nixpkgs.nixlore.dev>
In-Reply-To: <106779.r551975704@nixpkgs.nixlore.dev>
References: <106779@nixpkgs.nixlore.dev> <106779.r551975704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106779#discussion_r542918322
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -10152,4 +10152,14 @@
> [...]
> +    email = "anhdle14@icloud.com";
> +    github = "anhdle14";
> +    githubId = 9645992;
> +    keys = [{
> +      longkeyid = "rsa4096/0x0299AFF9ECBB5169";
> +      fingerprint = "AA4B 8EC3 F971 D350 482E  4E20 0299 AFF9 ECBB 5169";
> +    }];
> +  };

These changes need to be in a separate commit
