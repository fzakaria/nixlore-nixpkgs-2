From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] illum: 0.4 -> 0.5
Date: Wed, 22 Sep 2021 19:49:15 +0000
Message-ID: <138980.rc714259962@nixpkgs.nixlore.dev>
In-Reply-To: <138980.patch.4735d5bec28f@nixpkgs.nixlore.dev>
References: <138980@nixpkgs.nixlore.dev> <138980.patch.4735d5bec28f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138980#discussion_r714259962
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/illum/default.nix b/pkgs/tools/system/illum/default.nix
> @@ -1,18 +1,18 @@
> [...]
>    pname = "illum";
>  
>    src = fetchgit {
>      url = "https://github.com/jmesmon/illum.git";
>      fetchSubmodules = true;
> -    rev = "48ce8631346b1c88a901a8e4fa5fa7e8ffe8e418";
> -    sha256 = "05v3hz7n6b1mlhc6zqijblh1vpl0ja1y8y0lafw7mjdz03wxhfdb";
> +    rev = "f2b93649b3246985c23c8df8a75fd8db203e455f";

Please use release tags.
