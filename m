From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add a list of subsystem maintainers for release
Date: Mon, 28 Mar 2022 13:16:28 +0000
Message-ID: <165978.rc836418695@nixpkgs.nixlore.dev>
In-Reply-To: <165978.rc836404752@nixpkgs.nixlore.dev>
References: <165978@nixpkgs.nixlore.dev> <165978.rc836404752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165978#discussion_r836418695
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
> @@ -293,6 +540,25 @@ with lib.maintainers; {
>      scope = "Group registration for Serokell employees who collectively maintain packages.";
>    };
>  
> +  systemd = {
> +    members = [
> +      andir

I don't know about andir but I know that I don't need to mention flokli because he's already in the GitHub Team ;)
