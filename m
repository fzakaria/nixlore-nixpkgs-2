From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zsh-z: init at unstable-2021-02-15
Date: Mon, 26 Apr 2021 16:00:15 +0000
Message-ID: <120733.rc620435154@nixpkgs.nixlore.dev>
In-Reply-To: <120733.patch.d490493d0056@nixpkgs.nixlore.dev>
References: <120733@nixpkgs.nixlore.dev> <120733.patch.d490493d0056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120733#discussion_r620435154
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -11378,4 +11378,14 @@
> [...]
> +    email = "nixos@wilkins.tech";
> +    github = "evalexpr";
> +    githubId = 23485511;
> +    keys = [{
> +      longkeyid = "rsa4096/0x2D1D402E17763DD6";
> +      fingerprint = "8129 5B85 9C5A F703 C2F4  1E29 2D1D 402E 1776 3DD6";
> +    }];
> +  };

This should be in another commit `maintainers: add Jonatah Wilkins`
