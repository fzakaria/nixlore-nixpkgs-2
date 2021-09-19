From: "oppiliappan" <oppiliappan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sysz: init at 1.2.2
Date: Sun, 19 Sep 2021 10:23:07 +0000
Message-ID: <138507.rc711721123@nixpkgs.nixlore.dev>
In-Reply-To: <138507.patch.ea71d92e4e10@nixpkgs.nixlore.dev>
References: <138507@nixpkgs.nixlore.dev> <138507.patch.ea71d92e4e10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138507#discussion_r711721123
X-GitHub-Login: oppiliappan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -4431,6 +4431,12 @@
> [...]
>      name = "Hunter Jones";
>    };
> +  hleboulanger = {
> +    email = "hleboulanger@protonmail.com";
> +    name = "Harold Leboulanger";
> +    github = "thbkrhsw";
> +    githubId = 33122;
> +  };

Please put this into a separate commit with the message `maintainers: add NAME` and sort it alphabetically
