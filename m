From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] dotnet: fix some problems with nuget-to-nix and make it deterministic
Date: Sun, 02 Oct 2022 19:30:53 +0000
Message-ID: <193033.r1127684414@nixpkgs.nixlore.dev>
In-Reply-To: <193033@nixpkgs.nixlore.dev>
References: <193033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193033#pullrequestreview-1127684414
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Regenerated lockfiles of a few derivations and confirmed they're consistent on darwin. This looks good to me, thanks!

Result of `nixpkgs-review pr 193033` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  13 packages built:

- ArchiSteamFarm
- baget
- depotdownloader
- github-runner
- jellyfin
- nuget-to-nix
- omnisharp-roslyn
- opentabletdriver
- osu-lazer
- pinta
- python-language-server
- ryujinx
- xivlauncher

Reviewed-by: IvarWithoutBones <IvarWithoutBones@users.noreply.github.com>
