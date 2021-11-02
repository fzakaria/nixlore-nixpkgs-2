From: "avdv" <avdv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] dotnet-sdk_3: 3.1.19 -> 3.1.21 + dotnet-sdk_5: 5.0.10 -> 5.0.12
Date: Tue, 02 Nov 2021 13:13:25 +0000
Message-ID: <142468.c957542792@nixpkgs.nixlore.dev>
In-Reply-To: <142468@nixpkgs.nixlore.dev>
References: <142468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142468#issuecomment-957542792
X-GitHub-Login: avdv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 142468` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  10 packages failed to build:

- discordchatexporter-cli
- eventstore
- github-runner
- msbuild
- omnisharp-roslyn
- osu-lazer
- python-language-server
- roslyn
- ryujinx
- wasabibackend

  17 packages built:

- azure-functions-core-tools
- btcpayserver
- depotdownloader
- dotnet-aspnetcore (dotnetCorePackages.aspnetcore_5_0)
- dotnet-runtime (dotnetCorePackages.runtime_5_0)
- dotnet-sdk (dotnet-sdk_5 ,dotnetCorePackages.sdk_5_0)
- dotnet-sdk_3 (dotnetCorePackages.sdk_3_1)
- dotnetCorePackages.aspnetcore_3_1
- dotnetCorePackages.runtime_3_1
- jellyfin
- jetbrains.rider
- nbxplorer
- opentabletdriver
- prowlarr
- radarr
- vscode-extensions.ms-vsliveshare.vsliveshare
- wasabiwallet
