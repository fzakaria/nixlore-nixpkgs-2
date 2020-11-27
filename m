From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.ansible: split into ansible and ansible-base, update to 2.10.x
Date: Fri, 27 Nov 2020 22:05:58 +0000
Message-ID: <100147.c734999603@nixpkgs.nixlore.dev>
In-Reply-To: <100147@nixpkgs.nixlore.dev>
References: <100147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100147#issuecomment-734999603
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 100147` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages marked as broken and skipped:

- python27Packages.ansible
- python27Packages.ansible-base
- python27Packages.pytest-ansible

  15 packages built:

- ansible (ansible_2_10 ,python38Packages.ansible-base)
- ansible-lint (python38Packages.ansible-lint)
- ansible_2_8
- ansible_2_9
- kargo
- python37Packages.ansible
- python37Packages.ansible-base
- python37Packages.ansible-kernel
- python37Packages.ansible-lint
- python37Packages.ansible-runner
- python37Packages.pytest-ansible
- python38Packages.ansible
- python38Packages.ansible-kernel
- python38Packages.ansible-runner
- python38Packages.pytest-ansible
