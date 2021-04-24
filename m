From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wine{Unstable,Staging}: 6.5 -> 6.7
Date: Sat, 24 Apr 2021 09:37:57 +0000
Message-ID: <119181.c826065462@nixpkgs.nixlore.dev>
In-Reply-To: <119181@nixpkgs.nixlore.dev>
References: <119181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119181#issuecomment-826065462
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also added the 6.6 to 6.7 update.

```
$ nixpkgs-review rev wine-6.6
[...]
11 packages updated:
lutris lutris lutris-original pipelight winePackages.unstable (6.5 → 6.7) wineUnstable (6.5 → 6.7) winePackages.staging (6.5-staging → 6.7-staging) wineStaging (6.5-staging → 6.7-staging) wine-staging (6.5-staging → 6.7-staging) wineWowPackages.unstable (6.5 → 6.7) wineWowPackages.staging (6.5-staging → 6.7-staging)
[...]
9 packages built:
lutris lutris-free lutris-unwrapped pipelight wineStaging winePackages.staging wineUnstable wineWowPackages.staging wineWowPackages.unstable
```
