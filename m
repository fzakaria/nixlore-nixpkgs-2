From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet-sdk: move license files to the proper folder
Date: Sun, 02 Oct 2022 16:04:51 +0000
Message-ID: <194061.c1264676954@nixpkgs.nixlore.dev>
In-Reply-To: <194061@nixpkgs.nixlore.dev>
References: <194061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194061#issuecomment-1264676954
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 194061` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package blacklisted:

- tests.writers

  3 packages failed to build:

- jetbrains.rider
- vscode-extensions.ms-vsliveshare.vsliveshare
- xivlauncher

  43 packages built:

- ArchiSteamFarm
- alttpr-opentracker
- azure-functions-core-tools
- baget
- boogie (dotnetPackages.Boogie)
- btcpayserver
- depotdownloader
- discordchatexporter-cli
- dotnet-aspnetcore (dotnet-aspnetcore_6 ,dotnetCorePackages.aspnetcore_6_0)
- dotnet-aspnetcore_3 (dotnetCorePackages.aspnetcore_3_1)
- dotnet-aspnetcore_5 (dotnetCorePackages.aspnetcore_5_0)
- dotnet-aspnetcore_7 (dotnetCorePackages.aspnetcore_7_0)
- dotnet-runtime (dotnet-runtime_6 ,dotnetCorePackages.runtime_6_0)
- dotnet-runtime_3 (dotnetCorePackages.runtime_3_1)
- dotnet-runtime_5 (dotnetCorePackages.runtime_5_0)
- dotnet-runtime_7 (dotnetCorePackages.runtime_7_0)
- dotnet-sdk (dotnet-sdk_6 ,dotnetCorePackages.sdk_6_0)
- dotnet-sdk_3 (dotnetCorePackages.sdk_3_1)
- dotnet-sdk_5 (dotnetCorePackages.sdk_5_0)
- dotnet-sdk_7 (dotnetCorePackages.sdk_7_0)
- eventstore
- formula
- github-runner
- inklecate
- jackett
- jellyfin
- msbuild
- nbxplorer
- netcoredbg
- omnisharp-roslyn
- opentabletdriver
- osu-lazer
- pinta
- pre-commit
- prowlarr
- ps3-disc-dumper
- python-language-server
- radarr
- roslyn
- ryujinx
- scarab
- wasabibackend
- wasabiwallet
