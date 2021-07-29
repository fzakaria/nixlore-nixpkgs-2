From: "JesusMtnez" <JesusMtnez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slack: 4.17.0 -> 4.18.0
Date: Thu, 29 Jul 2021 09:00:42 +0000
Message-ID: <131772.rc678962751@nixpkgs.nixlore.dev>
In-Reply-To: <131772.rc678223492@nixpkgs.nixlore.dev>
References: <131772@nixpkgs.nixlore.dev> <131772.rc678223492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131772#discussion_r678962751
X-GitHub-Login: JesusMtnez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/slack/default.nix b/pkgs/applications/networking/instant-messengers/slack/default.nix
> @@ -44,11 +44,11 @@ let
> [...]
> +  x86_64-darwin-sha256 = "1qldmh0xdbl18gvxxsi2jvcq1ziwap3naxgax4gn36x5k25ipw5k";
>  
> -  x86_64-linux-version = "4.17.0";
> -  x86_64-linux-sha256 = "07ccms58pq27ilkyhcf6cgwb7qrddwil5kgy8yv95ljikqzi5rxi";
> +  x86_64-linux-version = "4.18.0";
> +  x86_64-linux-sha256 = "1dhdmi2rvww8m6400c5dc0c6mrircvflgwcja2rr7ry0lv98n6kh";
>  
>    aarch64-darwin-version = "4.17.0";

Fixed
