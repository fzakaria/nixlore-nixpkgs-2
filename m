From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.yamlfix: init at 0.7.2
Date: Tue, 30 Nov 2021 18:47:37 +0000
Message-ID: <146994.rc759566622@nixpkgs.nixlore.dev>
In-Reply-To: <146994.rc754285620@nixpkgs.nixlore.dev>
References: <146994@nixpkgs.nixlore.dev> <146994.rc754285620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146994#discussion_r759566622
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -6250,6 +6250,12 @@
>      githubId = 15692230;
>      name = "Muhammad Herdiansyah";
>    };
> +  koozz = {

That was the wrong template. Sorry.

----

Please put this into a separate commit with the message ``maintainers: add NAME`` and sort it alphabetically.
