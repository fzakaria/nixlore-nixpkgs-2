From: "unrooted" <unrooted@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Added maintainers for Red Code Labs packages
Date: Sat, 18 Dec 2021 10:19:40 +0000
Message-ID: <151030.rc771809063@nixpkgs.nixlore.dev>
In-Reply-To: <151030.rc771746937@nixpkgs.nixlore.dev>
References: <151030@nixpkgs.nixlore.dev> <151030.rc771746937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151030#discussion_r771809063
X-GitHub-Login: unrooted
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
> @@ -247,6 +247,15 @@ with lib.maintainers; {
> [...]
>  
> +  redcodelabs = {
> +    members = [
> +      unrooted
> +      wr0belj
> +      wintrmvte
> +    ];
> +    scope = "Maintain Red Code Labs related packages and modules."

Done, sorry for not noticing it.
