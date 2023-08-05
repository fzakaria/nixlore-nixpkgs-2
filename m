From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "Revert "python3: splice python within python3Packages.callPackage""
Date: Sat, 05 Aug 2023 14:50:22 +0000
Message-ID: <247245.c1666525746@nixpkgs.nixlore.dev>
In-Reply-To: <247245@nixpkgs.nixlore.dev>
References: <247245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247245#issuecomment-1666525746
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> This PR is targeted at `staging` which is a jillion commits ahead of the [revert-which-it-reverts](https://github.com/NixOS/nixpkgs/pull/245475), which was targeted at `master`. Obviously something in that jillion commits fixed [this](https://github.com/NixOS/nixpkgs/pull/245475#issuecomment-1652686302). The jillion commits includes two version bumps of `python-cryptography`, a patch to `openssl`, and a bunch of other stuff.

https://github.com/NixOS/nixpkgs/pull/247245#issuecomment-1666432904
