From: "urandom2" <urandom2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop: 6.0.1 -> 6.1.0
Date: Fri, 16 Dec 2022 01:16:36 +0000
Message-ID: <206225.rc1050282581@nixpkgs.nixlore.dev>
In-Reply-To: <206225.patch.fba7ac35adfd@nixpkgs.nixlore.dev>
References: <206225@nixpkgs.nixlore.dev> <206225.patch.fba7ac35adfd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206225#discussion_r1050282581
X-GitHub-Login: urandom2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/signal-desktop/default.nix b/pkgs/applications/networking/instant-messengers/signal-desktop/default.nix
> @@ -1,8 +1,8 @@
> [...]
>    signal-desktop = {
>      dir = "Signal";
> -    version = "6.0.1";
> -    hash = "sha256-7Cojhz3wBPd/13uVg2MgJXvR9QMPZcwBibk/sCrRMAE=";
> +    version = "6.1.0";
> +    hash = "sha256-70IQ/2yjHbez8SpZxqZKa/XWIEYA3cN7JAIM9kgjN30=";
>    };
>    signal-desktop-beta = {

can we get in the habit of updating `signal-desktop-beta` at the same time? they have shipped `6.2.0-beta.1`
