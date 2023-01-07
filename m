From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dotnet-sdk_6.0: 6.0.403 -> 6.0.405
Date: Sat, 07 Jan 2023 00:48:23 +0000
Message-ID: <206767.c1374316132@nixpkgs.nixlore.dev>
In-Reply-To: <206767@nixpkgs.nixlore.dev>
References: <206767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206767#issuecomment-1374316132
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 206767` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package blacklisted:

- tests.writers

  3 packages failed to build:

- jackett
- msbuild
- roslyn

  28 packages built:

- ArchiSteamFarm
- boogie (dotnetPackages.Boogie)
- btcpayserver
- depotdownloader
- discordchatexporter-cli
- dotnet-aspnetcore (dotnet-aspnetcore_6 ,dotnetCorePackages.aspnetcore_6_0)
- dotnet-runtime (dotnet-runtime_6 ,dotnetCorePackages.runtime_6_0)
- dotnet-sdk (dotnet-sdk_6 ,dotnetCorePackages.sdk_6_0)
- formula
- galaxy-buds-client
- github-runner
- jellyfin
- jetbrains.rider
- lidarr
- nbxplorer
- netcoredbg
- nuget-to-nix
- omnisharp-roslyn
- opentabletdriver
- osu-lazer
- pinta
- pre-commit
- prowlarr
- ps3-disc-dumper
- radarr
- scarab
- wasabiwallet
- xivlauncher
