From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Miscellaneous metadata updates
Date: Thu, 01 Apr 2021 12:15:46 +0000
Message-ID: <118172.rc605606784@nixpkgs.nixlore.dev>
In-Reply-To: <118172.rc605243457@nixpkgs.nixlore.dev>
References: <118172@nixpkgs.nixlore.dev> <118172.rc605243457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118172#discussion_r605606784
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/visidata/default.nix b/pkgs/applications/misc/visidata/default.nix
> @@ -46,5 +46,6 @@ buildPythonApplication rec {
>      maintainers = [ lib.maintainers.raskin ];
>      platforms = with lib.platforms; linux ++ darwin;

updated
