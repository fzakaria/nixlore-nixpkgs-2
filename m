From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.karton-core: init at 4.2.0
Date: Sat, 10 Apr 2021 21:53:44 +0000
Message-ID: <119082.rc611097720@nixpkgs.nixlore.dev>
In-Reply-To: <119082.patch.83838f723329@nixpkgs.nixlore.dev>
References: <119082@nixpkgs.nixlore.dev> <119082.patch.83838f723329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119082#discussion_r611097720
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -1707,6 +1707,12 @@
>      githubId = 3086255;
>      name = "Barry Moore II";
>    };
> +  chivay = {

This change should go into a separate commit in this PR.
