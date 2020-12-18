From: "rb2k" <rb2k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rpm: 4.15.1 -> 4.16.1.2
Date: Fri, 18 Dec 2020 22:42:37 +0000
Message-ID: <107126.c748354491@nixpkgs.nixlore.dev>
In-Reply-To: <107126@nixpkgs.nixlore.dev>
References: <107126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107126#issuecomment-748354491
X-GitHub-Login: rb2k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 107126` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build:

- diffoscope
- python37Packages.osc
- python38Packages.osc
- python39Packages.osc

  10 packages built:

- clair
- dell-530cdn
- ec2-utils
- epm
- libsolv
- nix-template-rpm
- python37Packages.rpm
- rpm (python38Packages.rpm)
- python39Packages.rpm
- rpmextract
