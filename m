From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] terraspace: init at 2.2.3
Date: Tue, 10 Jan 2023 15:30:46 +0000
Message-ID: <210012.rc1065926952@nixpkgs.nixlore.dev>
In-Reply-To: <210012.patch.5a8bcb2a73ea@nixpkgs.nixlore.dev>
References: <210012@nixpkgs.nixlore.dev> <210012.patch.5a8bcb2a73ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210012#discussion_r1065926952
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -9394,6 +9394,12 @@
>      githubId = 1776903;
>      name = "Andrew Abbott";
>    };
> +  mislavzanic = {

Please put this into a separate commit with the message ``maintainers: add NAME`` and sort it alphabetically.
