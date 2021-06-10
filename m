From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mininet: 2.3.0d6 -> 2.3.0
Date: Thu, 10 Jun 2021 18:18:40 +0000
Message-ID: <126470.rc649419668@nixpkgs.nixlore.dev>
In-Reply-To: <126470.patch.bceed2b6944f@nixpkgs.nixlore.dev>
References: <126470@nixpkgs.nixlore.dev> <126470.patch.bceed2b6944f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126470#discussion_r649419668
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/mininet/default.nix b/pkgs/tools/virtualization/mininet/default.nix
> @@ -40,7 +42,7 @@ stdenv.mkDerivation rec {
>    meta = with lib; {
>      description = "Emulator for rapid prototyping of Software Defined Networks";
>      license = {
> -      fullName = "Mininet 2.3.0d6 License";
> +      fullName = "Mininet 2.3.0 License";

Is the licensee free?

Also why does the version change!?
