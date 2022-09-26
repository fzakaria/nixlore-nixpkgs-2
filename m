From: "chivay" <chivay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unicorn: 2.0.0-rc7 -> 2.0.0
Date: Mon, 26 Sep 2022 19:14:14 +0000
Message-ID: <193066.c1258494249@nixpkgs.nixlore.dev>
In-Reply-To: <193066@nixpkgs.nixlore.dev>
References: <193066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193066#issuecomment-1258494249
X-GitHub-Login: chivay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  10 packages failed to build:

- adenum
- gef
- pwndbg
- pwntools (python310Packages.pwntools)
- python310Packages.qiling
- python310Packages.unicorn
- python39Packages.manticore
- python39Packages.pwntools
- python39Packages.qiling
- python39Packages.unicorn

  7 packages built:

- python310Packages.angr
- python310Packages.angrcli
- python310Packages.angrop
- python39Packages.angr
- python39Packages.angrcli
- python39Packages.angrop
- unicorn
