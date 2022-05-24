From: "Krutonium" <Krutonium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] betterdiscord-installer: 1.0.0-beta -> 1.1.1
Date: Tue, 24 May 2022 22:36:35 +0000
Message-ID: <153681.rc881026111@nixpkgs.nixlore.dev>
In-Reply-To: <153681.patch.1bb6c04ea225@nixpkgs.nixlore.dev>
References: <153681@nixpkgs.nixlore.dev> <153681.patch.1bb6c04ea225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153681#discussion_r881026111
X-GitHub-Login: Krutonium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -3533,6 +3533,12 @@
>      github = "ericnorris";
>      githubId = 1906605;
>    };
> +  "3nt3" = {

A friend of mine more familiar with this says this should likely be it's own Commit, as well as the part where you add yourself to the maintainers, breaking it up into 3 different commits that explain what they change.
