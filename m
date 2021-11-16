From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nsxiv: init at 27.1
Date: Tue, 16 Nov 2021 12:54:28 +0000
Message-ID: <141497.rc750244293@nixpkgs.nixlore.dev>
In-Reply-To: <141497.patch.68d15c2c7383@nixpkgs.nixlore.dev>
References: <141497@nixpkgs.nixlore.dev> <141497.patch.68d15c2c7383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141497#discussion_r750244293
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -12845,5 +12845,11 @@
>      github = "mbprtpmnr";
>      githubId = 88109321;
>    };
> +  dillenburg = {

Please put this into a separate commit with the message ``maintainers: add NAME`` and sort it alphabetically.
