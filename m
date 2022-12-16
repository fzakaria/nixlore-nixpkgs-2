From: "NobbZ" <NobbZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ta-lib: init at 0.4.0
Date: Fri, 16 Dec 2022 09:20:04 +0000
Message-ID: <206363.rc1050528096@nixpkgs.nixlore.dev>
In-Reply-To: <206363.patch.754f83125021@nixpkgs.nixlore.dev>
References: <206363@nixpkgs.nixlore.dev> <206363.patch.754f83125021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206363#discussion_r1050528096
X-GitHub-Login: NobbZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -11524,6 +11524,15 @@
> [...]
> +    email = "pr9@tuta.io";
> +    github = "rafa-dot-el";
> +    githubIb = 104688305;
> +    keys = [{
> +      longkeyid = "ed25519/0x469E3255A40D2AD6";
> +      fingerprint = "5F0B 3EAC F1F9 8155 0946 CDF5 469E 3255 A40D 2AD6";
> +    }];
> +  };

Can you make this an extra commit, preceeding the one that adds the "package"?
