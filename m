From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] invidious: unstable-2023-06-06 -> unstable-2023-07-05
Date: Wed, 09 Aug 2023 20:01:41 +0000
Message-ID: <243077.rc1289133968@nixpkgs.nixlore.dev>
In-Reply-To: <243077.patch.819c7120d198@nixpkgs.nixlore.dev>
References: <243077@nixpkgs.nixlore.dev> <243077.patch.819c7120d198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243077#discussion_r1289133968
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/invidious/versions.json b/pkgs/servers/invidious/versions.json
> @@ -4,9 +4,9 @@
>      "sha256": "sha256-EU6T9yQCdOLx98Io8o01rEsgxDFF/Xoy42LgPopD2/A="
>    },
>    "invidious": {
> -    "rev": "545a5937d87d31622e87bb2ba8151f8aecd66c81",
> +    "rev": "507bed6313b49564e53b69a5c9b4d072d1e05e4b",
>      "sha256": "sha256-1Ra3nLO2DsnTvyovteF0cOIl07GHbJyPbTYBRIyKuAs=",
> -    "version": "unstable-2023-06-06"
> +    "version": "unstable-2023-07-05"

The hash wasn't updated, seems like a mistake, see https://github.com/NixOS/nixpkgs/pull/248186 and https://github.com/NixOS/nixpkgs/pull/246447 for the next update
