From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python-vlc: 3.0.11115 -> 3.0.12118
Date: Sat, 08 May 2021 18:56:42 +0000
Message-ID: <121710.rc628784111@nixpkgs.nixlore.dev>
In-Reply-To: <121710.rc625960015@nixpkgs.nixlore.dev>
References: <121710@nixpkgs.nixlore.dev> <121710.rc625960015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121710#discussion_r628784111
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-vlc/default.nix b/pkgs/development/python-modules/python-vlc/default.nix
> @@ -8,11 +8,11 @@
> [...]
>    pname = "python-vlc";
> -  version = "3.0.11115";
> +  version = "3.0.12118";
>  
>    src = fetchPypi {
>      inherit pname version;
> -    sha256 = "a4d3bdddfce84a8fb1b2d5447193a0239c55c16ca246e5194d48efd59c4e236b";
> +    sha256 = "sha256-Vm8vfDA/aACFHKzAFt8cbu7AlK1j4KSdh9udaYCU8fs=";

Updated, thanks.
