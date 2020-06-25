From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.gdown: init at 3.11.1
Date: Thu, 25 Jun 2020 17:45:32 +0000
Message-ID: <91462.rc445731269@nixpkgs.nixlore.dev>
In-Reply-To: <91462.patch.e8e1133dfa12@nixpkgs.nixlore.dev>
References: <91462@nixpkgs.nixlore.dev> <91462.patch.e8e1133dfa12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91462#discussion_r445731269
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -1133,6 +1133,12 @@
> [...]
>      name = "Berno Strik";
>    };
> +  breakds = {
> +    email = "breakds@gmail.com";
> +    github = "breakds";
> +    githubId = 1111035;
> +    name = "Break Yang";
> +  };

please change the commit message to:
```
maintainers: add <name>
```
