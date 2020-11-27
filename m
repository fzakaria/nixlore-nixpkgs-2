From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] agdarsec: init at 0.4.1
Date: Fri, 27 Nov 2020 19:09:56 +0000
Message-ID: <100351.rc531736496@nixpkgs.nixlore.dev>
In-Reply-To: <100351.r540144381@nixpkgs.nixlore.dev>
References: <100351@nixpkgs.nixlore.dev> <100351.r540144381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100351#discussion_r531736496
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/vscodium.nix b/pkgs/applications/editors/vscode/vscodium.nix
> @@ -11,8 +11,8 @@ let
>    archive_fmt = if system == "x86_64-darwin" then "zip" else "tar.gz";
>  
>    sha256 = {
> -    x86_64-linux = "19y25yfkls53w4qlmipfvjig7zykgwx1010ny58k339fv181vdyq";
> -    x86_64-darwin = "1ak3pfvwdg51hcv2kyqpnhzkl7k23k5qk197sf6rv02kgwan7pxl";
> +    x86_64-linux = "0fhwqif9021sg22n8qqn3m2fml7sjb03ydgbakg1021i3y8zl599";

Please remove this from this PR.
