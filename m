From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] emuflight-configurator: init at 0.3.5
Date: Sun, 20 Jun 2021 19:55:26 +0000
Message-ID: <127524.rc654981426@nixpkgs.nixlore.dev>
In-Reply-To: <127524.patch.cf1088a14783@nixpkgs.nixlore.dev>
References: <127524@nixpkgs.nixlore.dev> <127524.patch.cf1088a14783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127524#discussion_r654981426
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -1202,6 +1202,12 @@
>      github = "beardhatcode";
>      githubId = 662538;
>    };
> +  beezow = {

Please add yourself as a maintainer by adding an alphabetically sorted entry to `maintainers/maintainer-list.nix` and commit this change into a separate commit with the message ``maintainers: add NAME``.
