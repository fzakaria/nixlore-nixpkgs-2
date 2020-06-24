From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27Packages.bitstruct: 8.10.0 -> 8.11.0
Date: Wed, 24 Jun 2020 21:17:40 +0000
Message-ID: <91329.r437013443@nixpkgs.nixlore.dev>
In-Reply-To: <91329@nixpkgs.nixlore.dev>
References: <91329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91329#pullrequestreview-437013443
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

failures are broken on target branch
```
https://github.com/NixOS/nixpkgs/pull/91329
11 packages failed to build:
google-music-scripts python37Packages.audio-metadata python37Packages.google-music python37Packages.google-music-proto python37Packages.google-music-utils python38Packages.audio-metadata python38Packages.canmatrix python38Packages.canopen python38Packages.google-music python38Packages.google-music-proto python38Packages.google-music-utils

7 packages built:
python27Packages.bitstruct python27Packages.canmatrix python27Packages.canopen python37Packages.bitstruct python37Packages.canmatrix python37Packages.canopen python38Packages.bitstruct
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
