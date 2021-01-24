From: "rb2k" <rb2k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rpm: add zstd support
Date: Sun, 24 Jan 2021 18:43:44 +0000
Message-ID: <110713.c766410739@nixpkgs.nixlore.dev>
In-Reply-To: <110713@nixpkgs.nixlore.dev>
References: <110713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110713#issuecomment-766410739
X-GitHub-Login: rb2k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 110713` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build:

- diffoscope
- python37Packages.osc
- python38Packages.osc
- python39Packages.osc

  16 packages built:

- clair
- dell-530cdn
- ec2-utils
- epm
- libdnf
- libmodulemd
- libsolv
- microdnf
- nix-template-rpm
- python37Packages.libmodulemd
- python37Packages.rpm
- python38Packages.libmodulemd
- rpm (python38Packages.rpm)
- python39Packages.libmodulemd
- python39Packages.rpm
- rpmextract
