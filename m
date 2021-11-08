From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chia-plotter: unstable -> 1.1.7
Date: Mon, 08 Nov 2021 18:32:06 +0000
Message-ID: <144882.rc744990326@nixpkgs.nixlore.dev>
In-Reply-To: <144882.patch.916595e6a1f0@nixpkgs.nixlore.dev>
References: <144882@nixpkgs.nixlore.dev> <144882.patch.916595e6a1f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144882#discussion_r744990326
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/chia-plotter/default.nix b/pkgs/applications/blockchains/chia-plotter/default.nix
> @@ -9,13 +9,13 @@
> [...]
> +  version = "1.1.7";
>  
>    src = fetchFromGitHub {
>      owner = "madMAx43v3r";
>      repo = "chia-plotter";
> -    rev = "974d6e5f1440f68c48492122ca33828a98864dfc";
> -    sha256 = "0dliswvqmi3wq9w8jp0sb0z74n5k37608sig6r60z206g2bwhjja";
> +    rev = "18cad340858f0dbcc8dafd0bda1ce1af0fe58c65";

Checks: https://github.com/madMAx43v3r/chia-plotter/commit/18cad340858f0dbcc8dafd0bda1ce1af0fe58c65

Upstream doesn't seem to provide releases or tags.
