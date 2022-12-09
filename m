From: "deejayem" <deejayem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] otel-cli: init at 0.0.20
Date: Fri, 09 Dec 2022 16:11:37 +0000
Message-ID: <203582.rc1044607350@nixpkgs.nixlore.dev>
In-Reply-To: <203582.patch.292ee77c817b@nixpkgs.nixlore.dev>
References: <203582@nixpkgs.nixlore.dev> <203582.patch.292ee77c817b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203582#discussion_r1044607350
X-GitHub-Login: deejayem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -4115,6 +4115,12 @@
>      githubId = 22533224;
>      name = "Emma Bastås";
>    };
> +  emattiza = {

When I added myself to this file, I was asked to do it as a separate commit (with message `maintainers: add NAME`). To be in alphabetical order, the entry should go before `emmabastas`, instead of after.
