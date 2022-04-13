From: "rytec-nl" <rytec-nl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nomachine-client: Added nomachine server and rename to nomachine
Date: Wed, 13 Apr 2022 06:56:23 +0000
Message-ID: <153072.rc849140667@nixpkgs.nixlore.dev>
In-Reply-To: <153072.rc841135672@nixpkgs.nixlore.dev>
References: <153072@nixpkgs.nixlore.dev> <153072.rc841135672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153072#discussion_r849140667
X-GitHub-Login: rytec-nl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -14147,4 +14147,10 @@
>      github = "nigelgbanks";
>      githubId = 487373;
>    };
> +  rytec-nl = {
> +    name = "Rens Porre";

I removed it for now, as it also kept causing a merge conflict when rebasing. I can add this in a new commit when the PR reaches completion :)
