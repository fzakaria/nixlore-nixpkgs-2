From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3.pkgs.w1thermsensor: init at 2.0.0
Date: Fri, 07 Apr 2023 21:52:43 +0000
Message-ID: <225226.rc1160985209@nixpkgs.nixlore.dev>
In-Reply-To: <225226.patch.0d49c6248493@nixpkgs.nixlore.dev>
References: <225226@nixpkgs.nixlore.dev> <225226.patch.0d49c6248493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225226#discussion_r1160985209
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -12506,6 +12506,15 @@
> [...]
> +    email = "quentin@mit.edu";
> +    github = "quentinmit";
> +    githubId = 115761;
> +    name = "Quentin Smith";
> +    keys = [{
> +      fingerprint = "1C71 A066 5400 AACD 142E  B1A0 04EE 05A8 FCEF B697";
> +    }];
> +  };

Needs go do into its own commit. `maintainers: add quentin`.
