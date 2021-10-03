From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mceinject: init at unstable-2013-01-19
Date: Sun, 03 Oct 2021 21:22:36 +0000
Message-ID: <140415.rc720909279@nixpkgs.nixlore.dev>
In-Reply-To: <140415.patch.e30966365a6f@nixpkgs.nixlore.dev>
References: <140415@nixpkgs.nixlore.dev> <140415.patch.e30966365a6f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140415#discussion_r720909279
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -888,6 +888,12 @@
>      githubId = 1296771;
>      name = "Anders Riutta";
>    };
> +  arkivm = {

Please put this into a separate commit with the message ``maintainers: add NAME`` and sort it alphabetically.
