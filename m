From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.pims: ignore also PendingDeprecationWarning
Date: Fri, 19 May 2023 14:30:24 +0000
Message-ID: <232840.c1554679133@nixpkgs.nixlore.dev>
In-Reply-To: <232840@nixpkgs.nixlore.dev>
References: <232840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232840#issuecomment-1554679133
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 232840` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages failed to build:

- python310Packages.dask-image
- python310Packages.dask-image.dist
- python310Packages.stytra
- python310Packages.stytra.dist
- python311Packages.dask-image
- python311Packages.dask-image.dist

  4 packages built:

- python310Packages.pims
- python310Packages.pims.dist
- python311Packages.pims
- python311Packages.pims.dist
