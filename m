From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ATS2: add support for Darwin platform with a GCC toolchain
Date: Sun, 21 Mar 2021 04:11:47 +0000
Message-ID: <89283.rc598217637@nixpkgs.nixlore.dev>
In-Reply-To: <89283.patch.35bb5cc75b18@nixpkgs.nixlore.dev>
References: <89283@nixpkgs.nixlore.dev> <89283.patch.35bb5cc75b18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89283#discussion_r598217637
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -842,6 +842,12 @@
>      githubId = 354741;
>      name = "Austin Butler";
>    };
> +  avanov = {

Please put this into a separate commit with the message ``maintainers: add avanov``.
