From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet: init 7.0
Date: Thu, 18 Aug 2022 20:52:44 +0000
Message-ID: <187133.rc949590891@nixpkgs.nixlore.dev>
In-Reply-To: <187133.rc948093078@nixpkgs.nixlore.dev>
References: <187133@nixpkgs.nixlore.dev> <187133.rc948093078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187133#discussion_r949590891
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -585,6 +585,7 @@ with pkgs;
>    dotnet-sdk_3 = dotnetCorePackages.sdk_3_1;
>    dotnet-sdk_5 = dotnetCorePackages.sdk_5_0;
>    dotnet-sdk_6 = dotnetCorePackages.sdk_6_0;
> +  dotnet-sdk_7 = dotnetCorePackages.sdk_7_0;

>  I can add dotnet-runtime_7 and dotnet-aspnetcore_7 packages if that's what you mean

Yeah, thats what I meant.
