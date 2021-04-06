From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] maintainers/team: add home-assistant team
Date: Tue, 06 Apr 2021 08:12:39 +0000
Message-ID: <118633.rc607629831@nixpkgs.nixlore.dev>
In-Reply-To: <118633.patch.0e31f097742d@nixpkgs.nixlore.dev>
References: <118633@nixpkgs.nixlore.dev> <118633.patch.0e31f097742d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118633#discussion_r607629831
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
> @@ -87,6 +87,13 @@ with lib.maintainers; {
>      scope = "Maintain GNOME desktop environment and platform.";
>    };
>  
> +  home-assistant = {
> +    members = [
> +      hexa
> +    ];

```suggestion
      hexa
      fab
    ];
```
