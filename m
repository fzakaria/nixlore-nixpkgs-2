From: "vdemeester" <vdemeester@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gauge: 1.1.6 -> 1.4.3
Date: Fri, 11 Feb 2022 10:02:29 +0000
Message-ID: <157532.rc804505797@nixpkgs.nixlore.dev>
In-Reply-To: <157532.rc803907068@nixpkgs.nixlore.dev>
References: <157532@nixpkgs.nixlore.dev> <157532.rc803907068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157532#discussion_r804505797
X-GitHub-Login: vdemeester
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/gauge/default.nix b/pkgs/development/tools/gauge/default.nix
> @@ -1,24 +1,25 @@
> [...]
> -   description = "Light weight cross-platform test automation";
> -   homepage    = "https://gauge.org";
> -   license     = licenses.gpl3;
> -   maintainers = [ maintainers.vdemeester ];
> -   platforms   = platforms.unix;
> +    description = "Light weight cross-platform test automation";
> +    homepage = "https://gauge.org";
> +    license = licenses.gpl3;

Oh interesting 🤔 did it change over time or did I mess up the first time 🤔
