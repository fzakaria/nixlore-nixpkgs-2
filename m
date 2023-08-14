From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] checkov: 2.3.361 -> 2.3.364
Date: Mon, 14 Aug 2023 08:01:50 +0000
Message-ID: <249058.c1676866490@nixpkgs.nixlore.dev>
In-Reply-To: <249058@nixpkgs.nixlore.dev>
References: <249058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249058#issuecomment-1676866490
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 249058` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build:

- python310Packages.scancode-toolkit
- python310Packages.scancode-toolkit.dist
- python311Packages.scancode-toolkit
- python311Packages.scancode-toolkit.dist

  6 packages built:

- checkov
- checkov.dist
- python310Packages.spdx-tools
- python310Packages.spdx-tools.dist
- python311Packages.spdx-tools
- python311Packages.spdx-tools.dist
