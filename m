From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] inputplug: init at 0.4.0
Date: Fri, 20 Aug 2021 16:10:15 +0000
Message-ID: <134949.rc693062162@nixpkgs.nixlore.dev>
In-Reply-To: <134949.patch.364a9a0ed650@nixpkgs.nixlore.dev>
References: <134949@nixpkgs.nixlore.dev> <134949.patch.364a9a0ed650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134949#discussion_r693062162
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -4927,6 +4927,12 @@
>      github = "jduan";
>      githubId = 452450;
>    };
> +  jecaro = {

this should be a separate commit: `maintainers: add jecaro`
