From: "robbevp" <robbevp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.dbaeumer.vscode-eslint: 2.2.6 -> 2.4.0
Date: Wed, 15 Mar 2023 14:54:17 +0000
Message-ID: <221316.rc1137222604@nixpkgs.nixlore.dev>
In-Reply-To: <221316.rc1137099034@nixpkgs.nixlore.dev>
References: <221316@nixpkgs.nixlore.dev> <221316.rc1137099034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221316#discussion_r1137222604
X-GitHub-Login: robbevp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
> @@ -753,8 +753,8 @@ let
>          mktplcRef = {
>            name = "vscode-eslint";
>            publisher = "dbaeumer";
> -          version = "2.2.6";
> -          sha256 = "sha256-1yZeyLrXuubhKzobWcd00F/CdU824uJDTkB6qlHkJlQ=";
> +          version = "2.4.0";
> +          sha256 = "02q5g5p2vy7yxm2l89zvlkfx4rkdyzrrjaa97gl5sf6g88k11igc";

Updated to use the SRI hash
