From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Added krunner-symbols
Date: Tue, 20 Jul 2021 15:36:20 +0000
Message-ID: <130588.rc673237051@nixpkgs.nixlore.dev>
In-Reply-To: <130588.patch.204f7e1725f6@nixpkgs.nixlore.dev>
References: <130588@nixpkgs.nixlore.dev> <130588.patch.204f7e1725f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130588#discussion_r673237051
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -4285,6 +4285,12 @@
>      githubId = 6074754;
>      name = "Hlodver Sigurdsson";
>    };
> +  hqurve = {

Please add yourself as a maintainer by adding an alphabetically sorted entry to `maintainers/maintainer-list.nix` and commit this change into a separate commit with the message ``maintainers: add NAME`` into this PR.
