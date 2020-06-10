From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hamster: init at 3.0.2
Date: Wed, 10 Jun 2020 14:12:25 +0000
Message-ID: <90051.rc438153782@nixpkgs.nixlore.dev>
In-Reply-To: <90051.patch.8c22f783549d@nixpkgs.nixlore.dev>
References: <90051@nixpkgs.nixlore.dev> <90051.patch.8c22f783549d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90051#discussion_r438153782
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -2540,6 +2540,16 @@
>      githubId = 11909469;
>      name = "Fabian Geiselhart";
>    };
> +  fabianhauser = {

This should be a separate commit.
