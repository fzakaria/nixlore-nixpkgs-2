From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] scala-cli: init at 0.0.7
Date: Mon, 25 Oct 2021 13:30:12 +0000
Message-ID: <142850.rc735600685@nixpkgs.nixlore.dev>
In-Reply-To: <142850.patch.6f7bf9bb0707@nixpkgs.nixlore.dev>
References: <142850@nixpkgs.nixlore.dev> <142850.patch.6f7bf9bb0707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142850#discussion_r735600685
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -6225,6 +6225,12 @@
>      githubId = 278013;
>      name = "Tomasz Kontusz";
>    };
> +  kubukoz = {

Please put this into a separate commit with the message ``maintainers: add NAME`` and sort it alphabetically.
