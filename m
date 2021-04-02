From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ydotool: 0.1.8 -> 2021-01-20
Date: Fri, 02 Apr 2021 23:56:42 +0000
Message-ID: <118364.rc606513717@nixpkgs.nixlore.dev>
In-Reply-To: <118364.patch.6401be45a936@nixpkgs.nixlore.dev>
References: <118364@nixpkgs.nixlore.dev> <118364.patch.6401be45a936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118364#discussion_r606513717
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -4283,6 +4283,12 @@
>      githubId = 2588851;
>      name = "Jan Solanti";
>    };
> +  jappie = {

Please put this into a separate commit with the message ``maintainers: add NAME`` and sort it alphabetically.
