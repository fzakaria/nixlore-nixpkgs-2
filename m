From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plexamp: 3.2.0 -> 3.3.1
Date: Fri, 06 Nov 2020 01:29:22 +0000
Message-ID: <102972.rc518470469@nixpkgs.nixlore.dev>
In-Reply-To: <102972.patch.3a4ace61f8a4@nixpkgs.nixlore.dev>
References: <102972@nixpkgs.nixlore.dev> <102972.patch.3a4ace61f8a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102972#discussion_r518470469
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/plexamp/default.nix b/pkgs/applications/audio/plexamp/default.nix
> @@ -2,13 +2,13 @@
>  
>  let
>    pname = "plexamp";
> -  version = "3.2.0";
> +  version = "3.3.1";
>    name = "${pname}-${version}";

This line is done automatically and should be removed.
