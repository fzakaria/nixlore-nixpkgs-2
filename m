From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Kicad: 5.1.6 -> 5.1.8
Date: Sat, 07 Nov 2020 18:10:01 +0000
Message-ID: <103051.rc519202852@nixpkgs.nixlore.dev>
In-Reply-To: <103051.rc519190719@nixpkgs.nixlore.dev>
References: <103051@nixpkgs.nixlore.dev> <103051.rc519190719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103051#discussion_r519202852
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/kicad/versions.nix b/pkgs/applications/science/electronics/kicad/versions.nix
> @@ -3,41 +3,41 @@
> [...]
>      libVersion = {
> -      version =			"2020-10-09";
> +      version =			"2020-11-07";
>        libSources = {
> -        i18n.rev =		"d24af2da8cab4ce1081c401909a4a880514e5549";
> -        i18n.sha256 =		"0r0sv52k84sw4jxf10lrmzwmn58d2fv5h57fdrspnmvnh10q63xf";
> +        i18n.rev =		"e89d9a89bec59199c1ade56ee2556591412ab7b0";
> +        i18n.sha256 =		"04zaqyhj3qr4ymyd3k5vjpcna64j8klpsygcgjcv29s3rdi8glfl";

no, the hashes are intended to align, someone just ran the previous version through something like nixpkgs-fmt
![image](https://user-images.githubusercontent.com/30512529/98448495-aaa2b680-212c-11eb-8545-6b3fe5c3b051.png)
