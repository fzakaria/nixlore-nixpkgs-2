From: "raphaelr" <raphaelr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildDotNet: don't pin openssl_1_1
Date: Thu, 30 Mar 2023 07:56:27 +0000
Message-ID: <214843.r1364534605@nixpkgs.nixlore.dev>
In-Reply-To: <214843@nixpkgs.nixlore.dev>
References: <214843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214843#pullrequestreview-1364534605
X-GitHub-Login: raphaelr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Result of `nixpkgs-review pr 214843` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package blacklisted:

- tests.writers

  51 packages built:

- ArchiSteamFarm
- BeatSaberModManager
- alttpr-opentracker
- azure-functions-core-tools
- boogie (dotnetPackages.Boogie)
- btcpayserver
- btcpayserver-altcoins
- commitizen
- commitizen.dist
- denaro
- depotdownloader
- discordchatexporter-cli
- dotnet-aspnetcore (dotnet-aspnetcore_6 ,dotnetCorePackages.aspnetcore_6_0)
- dotnet-aspnetcore_7 (dotnetCorePackages.aspnetcore_7_0)
- dotnet-aspnetcore_8 (dotnetCorePackages.aspnetcore_8_0)
- dotnet-runtime (dotnet-runtime_6 ,dotnetCorePackages.runtime_6_0)
- dotnet-runtime_7 (dotnetCorePackages.runtime_7_0)
- dotnet-runtime_8 (dotnetCorePackages.runtime_8_0)
- dotnet-sdk (dotnet-sdk_6 ,dotnetCorePackages.sdk_6_0)
- dotnet-sdk_7 (dotnetCorePackages.sdk_7_0)
- dotnet-sdk_8 (dotnetCorePackages.sdk_8_0)
- eventstore
- formula
- galaxy-buds-client
- github-runner
- inklecate
- jackett
- jellyfin
- jetbrains.rider
- lidarr
- marksman
- msbuild
- nbxplorer
- netcoredbg
- nuget-to-nix
- omnisharp-roslyn
- opentabletdriver
- osu-lazer
- pinta
- pre-commit
- pre-commit.dist
- prowlarr
- ps3-disc-dumper
- radarr
- readarr
- roslyn
- ryujinx
- scarab
- wasabibackend
- wasabiwallet
- xivlauncher

Reviewed-by: raphaelr <raphaelr@users.noreply.github.com>
