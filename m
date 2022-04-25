From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] dotnet-sdk: 6.0.201 -> 6.0.202
Date: Mon, 25 Apr 2022 15:50:25 +0000
Message-ID: <168486.r952100697@nixpkgs.nixlore.dev>
In-Reply-To: <168486@nixpkgs.nixlore.dev>
References: <168486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168486#pullrequestreview-952100697
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good to me, thank you :)

Result of `nixpkgs-review pr 168486` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package blacklisted:

- tests.writers

  16 packages built:

- ArchiSteamFarm
- btcpayserver
- discordchatexporter-cli
- dotnet-aspnetcore (dotnetCorePackages.aspnetcore_6_0)
- dotnet-runtime (dotnetCorePackages.runtime_6_0)
- dotnet-sdk (dotnet-sdk_6 ,dotnetCorePackages.sdk_6_0)
- github-runner
- inklecate
- jackett
- nbxplorer
- omnisharp-roslyn
- opentabletdriver
- osu-lazer
- pinta
- pre-commit
- ryujinx

Reviewed-by: IvarWithoutBones <IvarWithoutBones@users.noreply.github.com>
