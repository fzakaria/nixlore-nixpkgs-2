From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] dotnet-sdk: 6.0.300 -> 6.0.301
Date: Mon, 20 Jun 2022 17:56:43 +0000
Message-ID: <177991.r1012623948@nixpkgs.nixlore.dev>
In-Reply-To: <177991@nixpkgs.nixlore.dev>
References: <177991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177991#pullrequestreview-1012623948
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good to me, thanks!

Result of `nixpkgs-review pr 177991` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package blacklisted:

- tests.writers

  25 packages built:

- ArchiSteamFarm
- alttpr-opentracker
- btcpayserver
- depotdownloader
- discordchatexporter-cli
- dotnet-aspnetcore (dotnetCorePackages.aspnetcore_6_0)
- dotnet-runtime (dotnetCorePackages.runtime_6_0)
- dotnet-sdk (dotnet-sdk_6 ,dotnetCorePackages.sdk_6_0)
- formula
- github-runner
- inklecate
- jackett
- jellyfin
- jetbrains.rider
- nbxplorer
- netcoredbg
- omnisharp-roslyn
- opentabletdriver
- osu-lazer
- pinta
- pre-commit
- prowlarr
- radarr
- ryujinx
- xivlauncher

Reviewed-by: IvarWithoutBones <IvarWithoutBones@users.noreply.github.com>
