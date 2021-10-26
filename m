From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add cleeyv as nixpkgs maintainer
Date: Tue, 26 Oct 2021 21:16:01 +0000
Message-ID: <142912.rc736928018@nixpkgs.nixlore.dev>
In-Reply-To: <142912.patch.e8477708c9ce@nixpkgs.nixlore.dev>
References: <142912@nixpkgs.nixlore.dev> <142912.patch.e8477708c9ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142912#discussion_r736928018
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -2143,6 +2143,12 @@
>      githubId = 199180;
>      name = "Claes Wallin";
>    };
> +  cleeyv = {

@happysalada please don't merge maintainer entries that are unused. We don't want to collect stale entries.
