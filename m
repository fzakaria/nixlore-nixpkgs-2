From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] nhentai: init -> 0.4.16
Date: Wed, 25 Aug 2021 23:25:02 +0000
Message-ID: <135489.rc696178548@nixpkgs.nixlore.dev>
In-Reply-To: <135489.patch.5c32f2a4ee60@nixpkgs.nixlore.dev>
References: <135489@nixpkgs.nixlore.dev> <135489.patch.5c32f2a4ee60@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135489#discussion_r696178548
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -11006,6 +11006,12 @@
>      githubId = 10110;
>      name = "Travis B. Hartwell";
>    };
> +  travisdavis-ops = {

Please put this into a separate commit with the message ``maintainers: add NAME`` and sort it alphabetically.
