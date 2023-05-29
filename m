From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.bx-py-utils: disable a broken test on darwin
Date: Mon, 29 May 2023 19:35:05 +0000
Message-ID: <234730.c1567454238@nixpkgs.nixlore.dev>
In-Reply-To: <234730@nixpkgs.nixlore.dev>
References: <234730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234730#issuecomment-1567454238
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 234730` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python310Packages.jaraco-abode
- python310Packages.jaraco-abode.dist

  4 packages built:

- python310Packages.bx-py-utils
- python310Packages.bx-py-utils.dist
- python311Packages.bx-py-utils
- python311Packages.bx-py-utils.dist
