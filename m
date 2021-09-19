From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.angular.ng-template: 12.1.2 -> 12.2.0
Date: Sun, 19 Sep 2021 03:21:48 +0000
Message-ID: <138346.rc711675279@nixpkgs.nixlore.dev>
In-Reply-To: <138346.patch.4956c34a185a@nixpkgs.nixlore.dev>
References: <138346@nixpkgs.nixlore.dev> <138346.patch.4956c34a185a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138346#discussion_r711675279
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vscode-extensions/default.nix b/pkgs/misc/vscode-extensions/default.nix
> @@ -104,7 +104,7 @@ let
>          mktplcRef = {
>            name = "ng-template";
>            publisher = "Angular";
> -          version = "12.1.2";
> +          version = "12.2.0";
>            sha256 = "sha256-fIHh1eRmu4zSgrtZr0XwLB+1Ad6a/0ABC55akGr0DOA=";

Please also update the `sha256`.
