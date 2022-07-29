From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/35] nixosTest matrix (prev also modularity, option docs)
Date: Fri, 29 Jul 2022 09:08:20 +0000
Message-ID: <176557.rc933032810@nixpkgs.nixlore.dev>
In-Reply-To: <176557.rc932721290@nixpkgs.nixlore.dev>
References: <176557@nixpkgs.nixlore.dev> <176557.rc932721290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176557#discussion_r933032810
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/writing-nixos-tests.section.md b/nixos/doc/manual/development/writing-nixos-tests.section.md
> @@ -1,9 +1,9 @@
>  # Writing Tests {#sec-writing-nixos-tests}
>  
> -A NixOS test is a Nix expression that has the following structure:
> +A NixOS test is a Nix module that has the following structure:

Good point.
