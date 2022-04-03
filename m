From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nomachine-client: Added nomachine server and rename to nomachine
Date: Sun, 03 Apr 2022 00:47:06 +0000
Message-ID: <153072.rc841135672@nixpkgs.nixlore.dev>
In-Reply-To: <153072.r929615717@nixpkgs.nixlore.dev>
References: <153072@nixpkgs.nixlore.dev> <153072.r929615717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153072#discussion_r841135672
X-GitHub-Login: lucasew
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

Please put this in a separated commit
