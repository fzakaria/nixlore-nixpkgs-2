From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nextcloud-client: 3.2.2 -> 3.2.3
Date: Fri, 25 Jun 2021 18:25:09 +0000
Message-ID: <128092.rc658958360@nixpkgs.nixlore.dev>
In-Reply-To: <128092.rc658923362@nixpkgs.nixlore.dev>
References: <128092@nixpkgs.nixlore.dev> <128092.rc658923362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128092#discussion_r658958360
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/nextcloud-client/default.nix b/pkgs/applications/networking/nextcloud-client/default.nix
> @@ -53,6 +54,7 @@ mkDerivation rec {
>      qtgraphicaleffects
>      qtwebsockets
>      sqlite
> +    inkscape

Why is that, may you elaborate please? i dont quite understand all the differences between the available build inputs.
