From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tkdiff: init at 5.6
Date: Sun, 08 Oct 2023 12:30:40 +0000
Message-ID: <259340.rc1349689384@nixpkgs.nixlore.dev>
In-Reply-To: <259340.patch.57147fe506a2@nixpkgs.nixlore.dev>
References: <259340@nixpkgs.nixlore.dev> <259340.patch.57147fe506a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259340#discussion_r1349689384
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -14912,6 +14912,12 @@
>      githubId = 496447;
>      name = "Robert Hensing";
>    };
> +  robert-manchester = {

Please put this into a separate commit with the message ``maintainers: add NAME`` and sort it alphabetically.
