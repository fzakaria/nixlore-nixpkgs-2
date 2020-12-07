From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] shellhub-agent: Add service and package expressions
Date: Mon, 07 Dec 2020 17:56:30 +0000
Message-ID: <104419.rc537709811@nixpkgs.nixlore.dev>
In-Reply-To: <104419.patch.c95a08d73856@nixpkgs.nixlore.dev>
References: <104419@nixpkgs.nixlore.dev> <104419.patch.c95a08d73856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104419#discussion_r537709811
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -6563,6 +6563,12 @@
>      githubId = 111265;
>      name = "Ozan Sener";
>    };
> +  otavio = {

Please put this into a separate commit with the message ``maintainers: add otavio``.
