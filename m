From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] beets: 1.4.9 -> unstable-2020-12-22
Date: Sun, 03 Jan 2021 09:49:38 +0000
Message-ID: <108275.rc550982700@nixpkgs.nixlore.dev>
In-Reply-To: <108275.rc550981915@nixpkgs.nixlore.dev>
References: <108275@nixpkgs.nixlore.dev> <108275.rc550981915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108275#discussion_r550982700
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/beets/default.nix b/pkgs/tools/audio/beets/default.nix
> @@ -284,7 +284,7 @@ in pythonPackages.buildPythonApplication rec {
>      description = "Music tagger and library organizer";
>      homepage = "http://beets.io";
>      license = licenses.mit;
> -    maintainers = with maintainers; [ aszlig domenkozar pjones ];
> +    maintainers = with maintainers; [ aszlig domenkozar lovesegfault pjones ];

Done.
