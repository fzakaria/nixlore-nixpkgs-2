From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dotnetCorePackages.dotnet_8: build from source
Date: Sun, 07 Jan 2024 05:23:50 +0000
Message-ID: <190129.c1879949881@nixpkgs.nixlore.dev>
In-Reply-To: <190129@nixpkgs.nixlore.dev>
References: <190129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190129#issuecomment-1879949881
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 190129` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  11 packages failed to build:

- ArchiSteamFarm
- bililiverecorder
- dotnet8Packages.aspnetcore
- dotnet8Packages.runtime
- dotnet8Packages.sdk
- dotnet8Packages.sdk.artifacts
- dotnet8Packages.sdk.packages
- dotnet8Packages.vmr
- omnisharp-roslyn
- ryujinx
- tests.writers.simple.fsharp

  89 packages built:

- BeatSaberModManager
- alttpr-opentracker
- audiobookshelf
- avalonia-ilspy
- azure-functions-core-tools
- boogie (dotnetPackages.Boogie)
- btcpayserver
- btcpayserver-altcoins
- certdump
- csharp-ls
- dafny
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
- fable
- famistudio
- fantomas
- formula
- fsautocomplete
- galaxy-buds-client
- git-credential-manager
- github-runner
- godot3-mono
- godot3-mono-debug-server
- godot3-mono-export-templates
- godot3-mono-headless
- godot3-mono-headless.dev
- godot3-mono-headless.man
- godot3-mono-server
- godot3-mono.dev
- godot3-mono.man
- ilspycmd
- inklecate
- jackett
- jellyfin
- jetbrains.rider
- kavita
- libation
- lidarr
- marksman
- mqttmultimeter
- msbuild
- naps2
- nbxplorer
- netcoredbg
- networkminer
- nuget-to-nix
- openra
- opentabletdriver
- openutau
- osu-lazer
- pbm
- pinta
- pocket-updater-utility
- pre-commit
- pre-commit.dist
- prowlarr
- ps3-disc-dumper
- python310Packages.clr-loader
- python310Packages.clr-loader.dist
- python310Packages.pythonnet
- python310Packages.pythonnet.dist
- python311Packages.clr-loader
- python311Packages.clr-loader.dist
- python311Packages.pythonnet
- python311Packages.pythonnet.dist
- radarr
- readarr
- roslyn
- scarab
- slskd
- space-station-14-launcher
- tests.dotnet.project-references
- tests.writers.simple.fsharpNoNugetDeps
- tone
- torrentstream
- vintagestory
- wasabibackend
- xivlauncher
