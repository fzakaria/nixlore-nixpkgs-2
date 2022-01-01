From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mapnik: 3.1.0 -> unstable-2022-04-14
Date: Sat, 01 Jan 2022 14:08:21 +0000
Message-ID: <146039.rc777111885@nixpkgs.nixlore.dev>
In-Reply-To: <146039.rc777109029@nixpkgs.nixlore.dev>
References: <146039@nixpkgs.nixlore.dev> <146039.rc777109029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146039#discussion_r777111885
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-mapnik/default.nix b/pkgs/development/python-modules/python-mapnik/default.nix
> @@ -17,37 +19,42 @@
> [...]
>    src = fetchFromGitHub {
>      owner = "mapnik";
>      repo = "python-mapnik";
> -    rev = "7da019cf9eb12af8f8aa88b7d75789dfcd1e901b";
> -    sha256 = "0snn7q7w1ab90311q8wgd1z64kw1svm5w831q0xd6glqhah86qc8";
> +    rev = "a2c2a86eec954b42d7f00093da03807d0834b1b4";
> +    sha256 = "sha256-GwDdrutJOHtW7pIWiUAiu1xucmRvp7YFYB3YSCrDsrY=";
> +    fetchSubmodules = true;

Done :+1:
