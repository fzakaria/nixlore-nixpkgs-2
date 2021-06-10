From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] anup: init at 0.4.0
Date: Thu, 10 Jun 2021 19:13:07 +0000
Message-ID: <126100.rc649454581@nixpkgs.nixlore.dev>
In-Reply-To: <126100.patch.5de8597c9bb3@nixpkgs.nixlore.dev>
References: <126100@nixpkgs.nixlore.dev> <126100.patch.5de8597c9bb3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126100#discussion_r649454581
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -7185,6 +7185,12 @@
>      githubId = 818502;
>      name = "Nathan Yong";
>    };
> +  natto1784 = {

Please put this into a separate commit with the message ``maintainers: add NAME`` and sort it alphabetically.
