From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] podofo: 0.9.6 -> 0.9.7
Date: Tue, 09 Feb 2021 23:56:37 +0000
Message-ID: <112548.rc573338255@nixpkgs.nixlore.dev>
In-Reply-To: <112548.patch.55bce00cea5a@nixpkgs.nixlore.dev>
References: <112548@nixpkgs.nixlore.dev> <112548.patch.55bce00cea5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112548#discussion_r573338255
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/scribus/unstable.nix b/pkgs/applications/office/scribus/unstable.nix
> @@ -43,6 +43,13 @@ mkDerivation rec {
>      sha256 = "sha256-1CV2lVOc+kDerYq9rwTFHjTU10vK1aLJNNCObp1Dt6s=";
>    };
>  
> +  patches = [

cc maintainers @erictapen @Kiwi
