From: "D4ndellion" <D4ndellion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add gridsite package
Date: Thu, 30 Jun 2022 15:11:41 +0000
Message-ID: <179438.rc911147822@nixpkgs.nixlore.dev>
In-Reply-To: <179438.rc909133204@nixpkgs.nixlore.dev>
References: <179438@nixpkgs.nixlore.dev> <179438.rc909133204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179438#discussion_r911147822
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/gridsite/default.nix b/pkgs/misc/gridsite/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +  '';
> +
> +  outputs = [ "out" "cgi" "lib" "dev" "doc" "man" ];
> +
> +  meta = with lib; {
> +    description = "Grid Security for the Web";
> +    longDescription = ''
> +      GridSite was originally a web application developed for managing and formatting the content of http://www.gridpp.ac.uk.

I've sent you a DM so we can clear this misunderstanding up.
