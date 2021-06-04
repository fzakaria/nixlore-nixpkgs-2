From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cinnamon bulky
Date: Fri, 04 Jun 2021 08:17:11 +0000
Message-ID: <125619.rc645382705@nixpkgs.nixlore.dev>
In-Reply-To: <125619.patch.7d49ffbbe62a@nixpkgs.nixlore.dev>
References: <125619@nixpkgs.nixlore.dev> <125619.patch.7d49ffbbe62a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125619#discussion_r645382705
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/cinnamon/bulky/default.nix b/pkgs/desktops/cinnamon/bulky/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +  version = "1.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "linuxmint";
> +    repo = "bulky";
> +    rev = version;
> +    sha256 = "NBlP10IM/+u8IRds4bdFyGWg3pJLRmlSLsdlndMVQqg=";
> +    fetchSubmodules = false;

```suggestion
```
thats the default
