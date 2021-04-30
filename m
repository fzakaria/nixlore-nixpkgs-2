From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] frugal: init at 3.14.2
Date: Fri, 30 Apr 2021 13:00:10 +0000
Message-ID: <120721.rc623858240@nixpkgs.nixlore.dev>
In-Reply-To: <120721.patch.b8764372956f@nixpkgs.nixlore.dev>
References: <120721@nixpkgs.nixlore.dev> <120721.patch.b8764372956f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120721#discussion_r623858240
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -2457,6 +2457,12 @@
>      githubId = 40633781;
>      name = "Sergei S.";
>    };
> +  diogox = {

Please put this into a separate commit with the message ``maintainers: add diogox`` and sort it alphabetically.
