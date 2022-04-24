From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] dotnet-sdk: 6.0.201 -> 6.0.202
Date: Sun, 24 Apr 2022 12:04:36 +0000
Message-ID: <168486.c1107827412@nixpkgs.nixlore.dev>
In-Reply-To: <168486@nixpkgs.nixlore.dev>
References: <168486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168486#issuecomment-1107827412
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 168486` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

1 package blacklisted:

- tests.writers

  1 package failed to build and are new build failure:

- osu-lazer: log was empty

15 packages built:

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
- pinta
- pre-commit
- ryujinx
