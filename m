From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rustPlatform.importCargoLock: add support for git dependencies that use workspace inheritance
Date: Tue, 21 Feb 2023 02:04:03 +0000
Message-ID: <217232.c1437760475@nixpkgs.nixlore.dev>
In-Reply-To: <217232@nixpkgs.nixlore.dev>
References: <217232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217232#issuecomment-1437760475
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 217232` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- flare-floss

  5 packages built:

- matrix-conduit
- python310Packages.python-flirt
- python311Packages.python-flirt
- ruff
- sapling

Result of `nixpkgs-review pr 217232` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  3 packages failed to build:

- flare-floss
- python310Packages.python-flirt
- python311Packages.python-flirt

  3 packages built:

- matrix-conduit
- ruff
- sapling
