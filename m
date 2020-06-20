From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] home-assistant: 0.111.0 -> 0.111.4
Date: Sat, 20 Jun 2020 10:25:18 +0000
Message-ID: <91154.rc443120012@nixpkgs.nixlore.dev>
In-Reply-To: <91154.rc443119966@nixpkgs.nixlore.dev>
References: <91154@nixpkgs.nixlore.dev> <91154.rc443119966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91154#discussion_r443120012
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/frontend.nix b/pkgs/servers/home-assistant/frontend.nix
> @@ -4,11 +4,11 @@ buildPythonPackage rec {
>    # the frontend version corresponding to a specific home-assistant version can be found here
>    # https://github.com/home-assistant/home-assistant/blob/master/homeassistant/components/frontend/manifest.json
>    pname = "home-assistant-frontend";
> -  version = "20200603.2";
> +  version = "20200617.0";

I have to fix my upgrade script...
