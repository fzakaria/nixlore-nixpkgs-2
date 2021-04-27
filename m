From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zsh-z: init at unstable-2021-02-15
Date: Tue, 27 Apr 2021 12:55:07 +0000
Message-ID: <120733.rc621180345@nixpkgs.nixlore.dev>
In-Reply-To: <120733.patch.d490493d0056@nixpkgs.nixlore.dev>
References: <120733@nixpkgs.nixlore.dev> <120733.patch.d490493d0056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120733#discussion_r621180345
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -11378,4 +11378,14 @@
>      github = "zupo";
>      githubId = 311580;
>    };
> +  evalexpr = {

Please put this into a separate commit with the message ``maintainers: add NAME`` and sort it alphabetically.
