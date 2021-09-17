From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] dotnetCorePackages.*_5*: 5.0.0 -> 5.0.10
Date: Fri, 17 Sep 2021 17:11:19 +0000
Message-ID: <138296.r757688939@nixpkgs.nixlore.dev>
In-Reply-To: <138296@nixpkgs.nixlore.dev>
References: <138296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138296#pullrequestreview-757688939
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

We should probably make a proper way to automatically update the sdks, however this PR LGTM

```
https://github.com/NixOS/nixpkgs/pull/138296

24 packages built:
azure-functions-core-tools btcpayserver depotdownloader discordchatexporter-cli dotnet-sdk_3 dotnet-sdk_5 dotnetCorePackages.aspnetcore_3_1 dotnetCorePackages.aspnetcore_5_0 dotnetCorePackages.net_5_0 dotnetCorePackages.netcore_3_1 github-runner jellyfin jetbrains.rider msbuild nbxplorer omnisharp-roslyn opentabletdriver osu-lazer python-language-server radarr roslyn ryujinx vscode-extensions.ms-vsliveshare.vsliveshare wasabibackend
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
