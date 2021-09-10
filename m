From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers/teams: add openstack
Date: Fri, 10 Sep 2021 16:51:44 +0000
Message-ID: <137295.rc706330535@nixpkgs.nixlore.dev>
In-Reply-To: <137295.patch.81b4ca7fc397@nixpkgs.nixlore.dev>
References: <137295@nixpkgs.nixlore.dev> <137295.patch.81b4ca7fc397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137295#discussion_r706330535
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
> @@ -178,6 +178,15 @@ with lib.maintainers; {
>      scope = "Maintain the ecosystem around Matrix, a decentralized messenger.";
>    };
>  
> +  openstack = {
> +    memebers = [

typo => members
