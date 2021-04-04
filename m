From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rmlint: darwin.support
Date: Sun, 04 Apr 2021 18:10:28 +0000
Message-ID: <118461.rc606835558@nixpkgs.nixlore.dev>
In-Reply-To: <118461.patch.7462194620fc@nixpkgs.nixlore.dev>
References: <118461@nixpkgs.nixlore.dev> <118461.patch.7462194620fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118461#discussion_r606835558
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -118,6 +118,12 @@
>      githubId = 2258953;
>      name = "Aaron Schif";
>    };
> +  aaschmid = {

Please put this into a separate commit with the message ``maintainers: add aaschmid`` and sort it alphabetically.
